## Notes on Compilation

This project was developed using an older version of Xcode, which may occasionally cause issues with file references not being recognized correctly.

If you encounter build errors related to missing files or unresolved symbols:

1. In Xcode, right-click the `homework2` project group.
2. Select **"Add Files to 'homework2'"**.
3. Re-add the existing project directories/files if necessary.

This should restore proper file references and allow the project to compile successfully.





## SwiftUI Preview Compatibility Note

This project does not use the newer SwiftUI `#Preview` syntax due to limitations in my local development environment (older Xcode on unsupported hardware, 2013 MacBook), which does not support this directive.

Attempting to compile code containing `#Preview` results in the error:

**Use of unknown directive '#Preview'**

To ensure compatibility, I implemented all previews using the legacy `PreviewProvider` syntax.

All required preview functionality is present and fully operational using this approach, and the application behavior within the simulator is unaffected.



