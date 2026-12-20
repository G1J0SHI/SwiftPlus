Pod::Spec.new do |s|
  s.name                  = 'SwiftPlus'
  s.version               = '1.2.0'
  s.summary               = 'Swift Extension Library'
  s.description           = 'A Swift Extension Library.'
  s.homepage              = 'https://github.com/G1J0SHI/SwiftPlus'
  s.license               = { :type => 'MIT', :file => 'LICENSE' }
  s.author                = { 'Jeevan' => 'jeevan@g1joshi.dev' }
  s.source                = { :git => 'https://github.com/G1J0SHI/SwiftPlus.git', :tag => s.version.to_s }
  s.source_files          = 'Sources/**/*.swift'
  s.ios.deployment_target = '26.0'
  s.osx.deployment_target = '26.0'
  s.tvos.deployment_target = '26.0'
  s.watchos.deployment_target = '26.0'
  s.visionos.deployment_target = '26.0'
  s.macCatalyst.deployment_target = '26.0'
  s.swift_version         = '6.2'
end
