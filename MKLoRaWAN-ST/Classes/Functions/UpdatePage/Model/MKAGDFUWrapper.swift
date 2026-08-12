//
//  MKAGDFUWrapper.swift
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2026/8/11.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

import Foundation
import iOSMcuManagerLibrary
import CoreBluetooth

@objc public protocol MKAGDFUWrapperDelegate: AnyObject {
    func dfuProgressDidChange(_ progress: Float)
    func dfuStateDidChange(_ state: String)
    func dfuDidComplete()
    func dfuDidFail(withError error: String)
    func dfuDidCancel()
}

@objc public class MKAGDFUWrapper: NSObject {
    
    @objc public weak var delegate: MKAGDFUWrapperDelegate?
    
    private var transport: McuMgrBleTransport?
    private var dfuManager: FirmwareUpgradeManager?
    private var isUpdating: Bool = false
    
    @objc public override init() {
        super.init()
    }
    
    @objc public func startDFU(with peripheral: CBPeripheral, firmwareData: Data) {
        guard !isUpdating else {
            delegate?.dfuDidFail(withError: "DFU is already in progress")
            return
        }
        
        isUpdating = true
        
        // 创建 Transport
        transport = McuMgrBleTransport(peripheral)
        
        guard let transport = transport else {
            delegate?.dfuDidFail(withError: "Failed to create transport")
            isUpdating = false
            return
        }
        
        // 创建 FirmwareUpgradeManager
        dfuManager = FirmwareUpgradeManager(transport: transport, delegate: self)
        
        // 配置升级参数 - 使用 confirmOnly 模式
        let configuration = FirmwareUpgradeConfiguration(
            estimatedSwapTime: 10.0,
            eraseAppSettings: false,
            pipelineDepth: 1,
            byteAlignment: .disabled,
            reassemblyBufferSize: 0,
            upgradeMode: .confirmOnly
        )
        
        // 将 firmwareData 写入临时文件，创建 McuMgrPackage
        do {
            let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent("firmware.bin")
            try firmwareData.write(to: tempURL)
            let package = try McuMgrPackage(from: tempURL)
            
            // 开始升级
            dfuManager?.start(package: package, using: configuration)
        } catch {
            delegate?.dfuDidFail(withError: "Failed to create package: \(error.localizedDescription)")
            isUpdating = false
        }
    }
    
    @objc public func cancelDFU() {
        dfuManager?.cancel()
        isUpdating = false
    }
}

// MARK: - FirmwareUpgradeDelegate
extension MKAGDFUWrapper: FirmwareUpgradeDelegate {
    
    // MARK: - Required Methods
    
    public func upgradeDidStart(controller: any iOSMcuManagerLibrary.FirmwareUpgradeController) {
        print("DFU: Upgrade started")
        DispatchQueue.main.async {
            self.delegate?.dfuStateDidChange("Started")
        }
    }
    
    public func upgradeStateDidChange(from previousState: iOSMcuManagerLibrary.FirmwareUpgradeState, to newState: iOSMcuManagerLibrary.FirmwareUpgradeState) {
        let stateString: String
        switch newState {
        case .none:
            stateString = "None"
        case .requestMcuMgrParameters:
            stateString = "Requesting Parameters"
        case .bootloaderInfo:
            stateString = "Getting Bootloader Info"
        case .eraseAppSettings:
            stateString = "Erasing Settings"
        case .upload:
            stateString = "Uploading"
        case .success:
            stateString = "Success"
        case .validate:
            stateString = "Validating"
        case .test:
            stateString = "Testing"
        case .confirm:
            stateString = "Confirming"
        case .reset:
            stateString = "Resetting"
        case .resetIntoFirmwareLoader:
            stateString = "Resetting into FW Loader"
        @unknown default:
            stateString = "Unknown"
        }
        
        print("DFU State: \(stateString)")
        DispatchQueue.main.async {
            self.delegate?.dfuStateDidChange(stateString)
        }
    }
    
    public func upgradeDidComplete() {
        print("DFU: ✅ Upgrade completed successfully!")
        isUpdating = false
        DispatchQueue.main.async {
            self.delegate?.dfuDidComplete()
        }
    }
    
    public func upgradeDidFail(inState state: iOSMcuManagerLibrary.FirmwareUpgradeState, with error: any Error) {
        let stateString: String
        switch state {
        case .none:
            stateString = "None"
        case .requestMcuMgrParameters:
            stateString = "Requesting Parameters"
        case .bootloaderInfo:
            stateString = "Getting Bootloader Info"
        case .eraseAppSettings:
            stateString = "Erasing Settings"
        case .upload:
            stateString = "Uploading"
        case .success:
            stateString = "Success"
        case .validate:
            stateString = "Validating"
        case .test:
            stateString = "Testing"
        case .confirm:
            stateString = "Confirming"
        case .reset:
            stateString = "Resetting"
        case .resetIntoFirmwareLoader:
            stateString = "Resetting into FW Loader"
        @unknown default:
            stateString = "Unknown"
        }
        
        print("DFU: ❌ Upgrade failed in state: \(stateString), error: \(error.localizedDescription)")
        isUpdating = false
        DispatchQueue.main.async {
            self.delegate?.dfuDidFail(withError: "Failed in \(stateString): \(error.localizedDescription)")
        }
    }
    
    public func upgradeDidCancel(state: iOSMcuManagerLibrary.FirmwareUpgradeState) {
        let stateString: String
        switch state {
        case .none:
            stateString = "None"
        case .requestMcuMgrParameters:
            stateString = "Requesting Parameters"
        case .bootloaderInfo:
            stateString = "Getting Bootloader Info"
        case .eraseAppSettings:
            stateString = "Erasing Settings"
        case .upload:
            stateString = "Uploading"
        case .success:
            stateString = "Success"
        case .validate:
            stateString = "Validating"
        case .test:
            stateString = "Testing"
        case .confirm:
            stateString = "Confirming"
        case .reset:
            stateString = "Resetting"
        case .resetIntoFirmwareLoader:
            stateString = "Resetting into FW Loader"
        @unknown default:
            stateString = "Unknown"
        }
        
        print("DFU: Upgrade cancelled in state: \(stateString)")
        isUpdating = false
        DispatchQueue.main.async {
            self.delegate?.dfuDidCancel()
        }
    }
    
    // MARK: - Optional Methods
    
    public func uploadProgressDidChange(bytesSent: Int, imageSize: Int, timestamp: Date) {
        let progress = imageSize > 0 ? Float(bytesSent) / Float(imageSize) : 0
        print("DFU Progress: \(Int(progress * 100))% (\(bytesSent)/\(imageSize) bytes)")
        DispatchQueue.main.async {
            self.delegate?.dfuProgressDidChange(progress)
        }
    }
}
