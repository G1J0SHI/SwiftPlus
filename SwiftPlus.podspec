Pod::Spec.new do |s|
  s.name                  = 'SwiftPlus'
  s.version               = '2.0.0'
  s.summary               = 'Swift & SwiftUI Extension Library'
  s.description           = 'Lightweight Swift and SwiftUI extensions.'
  s.homepage              = 'https://github.com/G1J0SHI/SwiftPlus'
  s.license               = { :type => 'MIT', :file => 'LICENSE' }
  s.author                = { 'Jeevan' => 'jeevan@g1joshi.dev' }
  s.source                = { :git => 'https://github.com/G1J0SHI/SwiftPlus.git', :tag => s.version.to_s }
  s.ios.deployment_target = '26.0'
  s.osx.deployment_target = '26.0'
  s.tvos.deployment_target = '26.0'
  s.watchos.deployment_target = '26.0'
  s.visionos.deployment_target = '26.0'
  s.swift_version         = '6.2'
  s.default_subspec       = 'Core'

  s.subspec 'Core' do |core|
    core.source_files = 'Sources/SwiftPlus/**/*.swift'
  end

  s.subspec 'SwiftUI' do |ui|
    ui.dependency 'SwiftPlus/Core'
    ui.source_files = 'Sources/SwiftUIPlus/**/*.swift'
    ui.frameworks   = 'SwiftUI'
  end
end
