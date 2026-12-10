%Doctor.Config{
  ignore_modules: [],
  ignore_paths: [~r"^deps/", ~r"^test/"],
  min_module_doc_coverage: 0,
  min_module_spec_coverage: 0,
  min_overall_doc_coverage: 88,
  min_overall_moduledoc_coverage: 100,
  min_overall_spec_coverage: 58,
  exception_moduledoc_required: true,
  raise: false,
  reporter: Doctor.Reporters.Full,
  struct_type_spec_required: true,
  umbrella: false
}
