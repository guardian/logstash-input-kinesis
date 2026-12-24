# coding: utf-8
version = File.read(File.expand_path(File.join(File.dirname(__FILE__), "VERSION"))).strip

Gem::Specification.new do |spec|
  spec.name          = "logstash-input-kinesis"
  spec.version       = version
  spec.authors       = ["Brian Palmer"]
  spec.email         = ["brian@codekitchen.net"]
  spec.summary       = "Receives events through an AWS Kinesis stream"
  spec.description   = %q{This gem is a logstash plugin required to be installed on top of the Logstash core pipeline using $LS_HOME/bin/plugin install gemname. This gem is not a stand-alone program}
  spec.homepage      = "https://github.com/logstash-plugins/logstash-input-kinesis"
  spec.licenses      = ['Apache-2.0']

  spec.files         = Dir['lib/**/*','spec/**/*','vendor/**/*','*.gemspec','*.md','CONTRIBUTORS','Gemfile','LICENSE','NOTICE.TXT','VERSION']
  spec.test_files    = spec.files.grep(%r{^(test|spec|features)/})
  spec.require_paths = ['lib', 'vendor/jar-dependencies/runtime-jars']

  # Special flag to let us know this is actually a logstash plugin
  spec.metadata      = { "logstash_plugin" => "true", "logstash_group" => "input" }

  spec.platform      = 'java'

  spec.add_runtime_dependency 'logstash-core', '>= 8.9.0'

  spec.requirements << "jar 'software.amazon.kinesis:amazon-kinesis-client', '3.5.4'"
  spec.requirements << "jar 'software.amazon.awssdk:kinesis', '2.41.21'"
  spec.requirements << "jar 'software.amazon.awssdk:dynamodb', '2.41.21'"
  spec.requirements << "jar 'software.amazon.awssdk:cloudwatch', '2.41.21'"
  spec.requirements << "jar 'software.amazon.awssdk:sts', '2.41.21'"
  spec.requirements << "jar 'software.amazon.awssdk:auth', '2.41.21'"
  spec.requirements << "jar 'software.amazon.awssdk:regions', '2.41.21'"
  spec.requirements << "jar 'software.amazon.awssdk:apache-client', '2.41.21'"
  spec.requirements << "jar 'software.amazon.kinesis:amazon-kinesis-client-multilang', '3.5.4'"

  # Pin transitive dependencies to fix high-severity CVEs
  spec.requirements << "jar 'io.netty:netty-codec-http', '4.1.137.Final'"            # CVE-2026-42587, CVE-2026-41417
  spec.requirements << "jar 'io.netty:netty-codec-http2', '4.1.137.Final'"           # CVE-2026-42587
  spec.requirements << "jar 'io.netty:netty-codec', '4.1.137.Final'"                 # CVE-2026-42583
  spec.requirements << "jar 'io.netty:netty-handler', '4.1.137.Final'"               # CVE-2026-44249, CVE-2026-45416, CVE-2026-50010
  spec.requirements << "jar 'com.squareup.wire:wire-runtime', '6.4.5'"               # CVE-2026-45799
  spec.requirements << "jar 'com.squareup.wire:wire-runtime-jvm', '6.4.5'"           # CVE-2026-45799
  spec.requirements << "jar 'org.apache.kafka:kafka-clients', '4.2.2'"               # CVE-2026-35554, CVE-2026-111108, CVE-2026-111115
  spec.requirements << "jar 'org.xerial.snappy:snappy-java', '1.1.10.9'"             # CVE-2026-93451
  spec.requirements << "jar 'com.fasterxml.jackson.core:jackson-databind', '2.21.7'" # CVE-2026-68497
  spec.requirements << "jar 'com.google.guava:guava', '33.7.2-jre'"                  # CVE-2026-102554

  # Pin lz4-java to a specific version that fixes the following CVEs:
  # CVE-2026-59949, CVE-2026-106451, CVE-2026-106450,
  # CVE-2026-106452,CVE-2026-106453, CVE-2026-106449
  spec.requirements << "jar 'at.yawk.lz4:lz4-java', '1.14.0'"

  spec.add_runtime_dependency "logstash-core-plugin-api", ">= 1.60", "<= 2.99"

  spec.add_development_dependency 'logstash-devutils'
  spec.add_development_dependency 'jar-dependencies', '~> 0.4.0'
  spec.add_development_dependency "logstash-codec-json"
end
