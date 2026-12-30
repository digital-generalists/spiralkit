# SpiralKit by Digital Generalists

*A drawing framework for iOS*

## What Is SpiralKit

[SpiralKit](http://digitalgeneralists.com/spiralkit) is a drawing framework for iOS written in Objective-C. The framework enables drawing on a UIView in iOS and ships with pen, highlighter, and eraser drawing effects.

The framework is built specifically to enable adding new effects, color spaces, and drawing algorithms in a modular fashion. If you want to provide a unique drawing effect, support of the CMYK color space, or add a custom drawing algorithm, you can add such features to [SpiralKit](http://digitalgeneralists.com/spiralkit) without having to modify the fundamental components of the framework in most cases.

## Documentation

Complete documentation for SpiralKit can be found [here](http://digitalgeneralists.com/spiralkit/documentation).

## License

[SpiralKit](http://digitalgeneralists.com/spiralkit) is released under the [Apache License 2.0](http://www.apache.org/licenses/LICENSE-2.0).

See the [`LICENSE.txt`](LICENSE.txt) file for the formal license specification.

## Prerequisites and Supported Versions

### Prerequisites

[SpiralKit](http://digitalgeneralists.com/spiralkit) is an iOS-specific framework.  To build and use [SpiralKit](http://digitalgeneralists.com/spiralkit), you need to have Xcode installed.  

The provided Xcode project files are generated from Xcode 6.3.1.

* Xcode \[[download](https://developer.apple.com/xcode/)\]

Xcode should be the only prerequisite for using [SpiralKit](http://digitalgeneralists.com/spiralkit).  If you want to run [SpiralKit](http://digitalgeneralists.com/spiralkit) on a device, you’ll need an iOS device.

### Supported Versions

The code for [SpiralKit](http://digitalgeneralists.com/spiralkit) is verified back to iOS 8.0.  Theoretically, the functional code should be portable back to iOS 5.1.

Feel free to attempt to take [SpiralKit](http://digitalgeneralists.com/spiralkit) back all the way to 5.1, but there may be compiler warnings and the provided build scripts and project files likely won't function as intended for builds targeting versions of iOS prior to 8.0.

The best bet for pre-iOS 8 integration of the framework is direct incorporation of the [SpiralKit](http://digitalgeneralists.com/spiralkit) source into your application binary.

## IDE

[SpiralKit](http://digitalgeneralists.com/spiralkit) was developed using Xcode 4.3.2 through 6.3.1.  Project files for Xcode 6.3.1 are included with the distribution.

## Building and Packaging

[SpiralKit](http://digitalgeneralists.com/spiralkit) uses Xcode build profiles linked to shell scripts as its primary build system.  


### Building the Framework

#### Building for Development Environments

To build the framework for development:

	Open the SpiralKit project in Xcode
	Select the 'Development' build profile
	Press 'Cmd+B'
	
The `Development` build profile will create a debug build of the framework with a `DEVBUILD` build number.  The `DGSKLog` macro will output logging statements via `NSLog` in these builds.

#### Building for Internal Test Environments

To build the framework for internal release (for QA or beta testing for example):

	Open the SpiralKit project in Xcode
	Select the 'Internal Release' build profile
	Press 'Cmd+B'
	
The `Internal Release` build profile will create a release build of the framework with an `INT` build number prefix.  The `DGSKLog` macro will not output any logging statements in these builds.

#### Building for Public Release

To build the framework for public release:

	Open the SpiralKit project in Xcode
	Select the 'Public Release' build profile
	Press 'Cmd+B'
	
The `Public Release` build profile will create a release build of the framework without the `INT` build number prefix.  The `DGSKLog` macro will not output any logging statements in these builds.

### Packaging the Framework

Building the framework will create a working version of [SpiralKit](http://digitalgeneralists.com/spiralkit) that can be used within the iOS simulator. However, finding and configuring an optimized version of the built framework for inclusion in an application requires some additional work. The packaging build profiles simplify and largely automate these tasks.

#### Packaging as a Universal Binary

The `Create-[release profile]-Universal-Framework` build profiles will create a version of the framework that will run on both iOS devices and the Xcode simulator.

To package the framework as a Universal binary:

	Open the SpiralKit project in Xcode
	Select the appropriate 'Development', 'Internal Release', or 'Public Release' build profile
	Select the iOS Device build target
	Press 'Cmd+B'
	Select any iOS simulator build target
	Press 'Cmd+B'
	Select the appropriate 'Create-[release profile]-Universal-Framework' build profile
	Press 'Cmd+B'
		
`Create-[release profile]-Universal-Framework` build profiles are provided for `Development`, `Internal Release`, and `Public Release` release profiles.  The `Create-[release profile]-Universal-Framework` build profiles require that both the Xcode simulator and iOS device builds are done prior to running a `Create-[release profile]-Universal-Framework` build profile.

The packaged framework will be created in the `[SpiralKit project root]/build_ouput` directory.

#### Packaging as an iOS-Only Binary

The `Create-[release profile]-iOS-Only-Framework` build profiles will create a version of the framework that will run only on iOS devices. This may be valuable for release versions of an application as the created binary is significantly smaller than the universal binary version.

To package the framework as an iOS-only binary:

	Open the SpiralKit project in Xcode
	Select the appropriate 'Development', 'Internal Release', or 'Public Release' build profile
	Select the iOS Device build target
	Press 'Cmd+B'
	Select the appropriate 'Create-[release profile]-iOS-Only-Framework' build profile
	Press 'Cmd+B'
	
`Create-[release profile]-iOS-Only-Framework` build profiles are provided for `Development`, `Internal Release`, and `Public Release` release profiles.  The `Create-[release profile]-iOS-Only-Framework` build profiles require that the iOS device build is done prior to running a `Create-[release profile]-iOS-Only-Framework` build profile.

The packaged framework will be created in the `[SpiralKit project root]/build_ouput` directory.

## Including SpiralKit in an Application

To include a built version of the [SpiralKit](http://digitalgeneralists.com/spiralkit) framework in an application:

- Build and package a version of the framework as described above
- Create a new application via Xcode
- Open the new project in Xcode
- Select the project file and click **General** in the code editor window
- Find the **Embedded Binaries** section and click the **+** button
- Navigate to the directory containing the local copy of the [SpiralKit](http://digitalgeneralists.com/spiralkit) framework that was just built and select **SpiralKit.framework**
- In any file that references an API, class, or protocol from the framework, add an import statement for the [SpiralKit](http://digitalgeneralists.com/spiralkit) framework to the referencing source file.  This is essentially the same operation you would perform for a pre-packaged iOS-framework such as UIKit.

        #import <SpiralKit/SpiralKit.h>

- Create data provider classes to manage the drawing operations

All provided cache-based drawing algorithms require a data provider class that complies with the [`DGSKCacheDrawDataProviderProtocol`](./SpiralKit/SpiralKit/DGSKCacheDrawDataProviderProtocol.h) protocol.

All provided stroke-based drawing algorithms require a data provider class that complies with the [`DGSKStrokeDrawDataProviderProtocol`](/SpiralKit/SpiralKit/DGSKStrokeDrawDataProviderProtocol.h) protocol.

Both [`DGSKCacheDrawDataProviderProtocol`](/SpiralKit/SpiralKit/DGSKCacheDrawDataProviderProtocol.h) and [`DGSKStrokeDrawDataProviderProtocol`](/SpiralKit/SpiralKit/DGSKStrokeDrawDataProviderProtocol.h) inherit from [`DGSKDrawDataProviderProtocol`](/SpiralKit/SpiralKit/DGSKDrawDataProviderProtocol.h).

These protocols can be mixed within the same class, meaning that cache-based and stroke-based drawing algorithms can share the same data provider assuming the class implements both protocols.

See the SpiralKitReference application for a basic implementation of a class implementing both protocols or the [SpiralKit documentation](http://digitalgeneralists.com/spiralkit/documentation) for complete information on implementing the protocols.

- Wire [SpiralKit](http://digitalgeneralists.com/spiralkit) into the application

		/***/
		@implementation ViewController

		//@property (strong, nonatomic) UIView *drawView;
		@synthesize drawView = _drawView;
		//@property (strong, nonatomic) DrawData* drawData;
		@synthesize drawData = _drawData;

		- (void)viewDidLoad
		{
			[super viewDidLoad];

			[self.view setBackgroundColor:[UIColor whiteColor]];

			self.drawData = [[DrawData alloc] init];
			// This can be substituted with any DGSKDrawViewProtool-compliant implementation of UIView.
			self.drawView = [[DGSKDrawView alloc] initWithFrame:self.view.frame];

			id stylingProvider = [DGSKDrawContextStylingProviderFactory createInstanceForDrawToolType:DGSKDrawToolTypeNormal];
			stylingProvider.color = [UIColor blackColor];
			stylingProvider.lineWidth = 2;
			[stylingProvider.effectsEngine calibrateToStylingProvider:stylingProvider];

			// Returns the draw engine instance if you need to track it.
			[DGSKDrawEngineFactory createInstanceForDrawView:self.drawView withStylingProvider:stylingProvider data:self.drawData];

			[self.view insertSubview:self.drawView atIndex:0];
		}

		/***/
		@end

That's it. After performing the above steps, you should be able to draw on the inserted 'drawView' UIView instance within your application's UI.

See the SpiralKitReference application for a basic implementation of a ViewController implementing [SpiralKit](http://digitalgeneralists.com/spiralkit) or the [SpiralKit documentation](http://digitalgeneralists.com/spiralkit/documentation) for complete information on implementing [SpiralKit](http://digitalgeneralists.com/spiralkit).

## The Reference Implementation

The [SpiralKit](http://digitalgeneralists.com/spiralkit) reference implementation provides a very simple implementation of including [SpiralKit](http://digitalgeneralists.com/spiralkit) in an application and should be used to provide guidance on how to incorporate [SpiralKit](http://digitalgeneralists.com/spiralkit) into an application.

The reference implementation links to a pre-compiled universal instance of the [SpiralKit](http://digitalgeneralists.com/spiralkit) framework. This provided build of the framework linked to the reference implementation can be found at `[reference implementation source directory]/framework-releases`.

## CI/CD

Releases are tagged `vX.Y.Z`. A push or merge to `main` deploys and publishes nothing.

Every pull request and every push to `main` ends in one check, `ci-ok`. It tests the framework (the `Development` scheme) and the `SpiralKitReference` app on an iOS simulator and builds the `Public Release` scheme, without signing. The run states how many tests ran in each of the two projects and shows their coverage in the run summary and, on a pull request, in a comment. `ci-ok` is red when a step fails or a job is skipped by accident, and merging to `main` needs a pull request with a green `ci-ok`.

To add a test, add the file to the target `SpiralKitTests` or `SpiralKitReferenceTests` in Xcode: these projects list every file in the project file, so a file that is only copied into the folder does not run.

### Security checks

`ci-ok` also covers the job `security`, which reports on:

- the Objective-C code of the framework, the reference app and both test targets, read by Xcode's static analyzer for the `Development` scheme of `SpiralKit.xcodeproj` and the `SpiralKitReference` scheme;
- the workflow files, read by CodeQL;
- the Objective-C files, checked for known unsafe patterns;
- the packages, settings, shell scripts and workflows of the repository;
- on a pull request, what GitHub's dependency review knows about the packages that the change adds.

CodeQL does not read Objective-C; Xcode's analyzer does that part. The `Public Release` scheme compiles the same files as `Development`, so it is not analyzed again. The prebuilt frameworks under `SpiralKitReference/framework-releases/` are binaries, which no scanner reads.

The analyzer's result comes from the job that builds the change, so a change to a build script or a project file has to be read with that in mind.

Secrets are checked by GitGuardian on pull requests and on pushes, and GitHub's push protection refuses a push that holds a secret it recognises.

| When | What it compares with |
|---|---|
| Pull request | The base branch: only what the change brings counts as new. The analyzer's findings, and CodeQL's before it has read `main`, are compared with the baseline. |
| Push to `main` | The commit before the push, and the baseline for the analyzer and CodeQL. |
| Mondays, and by hand (`security.yml`) | The baseline. All findings of `main` are listed. |

The check turns red for a new finding of high, critical or unknown severity. For the analyzer, memory, null and security checks count as high, among them a null passed to, or returned by, something declared `nonnull`. Other findings are listed only. It is also red when a scan cannot run or be read, when an accepted finding has expired, and when GitGuardian does not report success. A push to `main` without a pull request is red until it has been scanned, see [a push without a pull request](https://github.com/digital-generalists/ci-workflows#a-push-without-a-pull-request).

To accept a finding, add an entry to the list `accepted` in `.github/security-accept.json`. The report of a red run offers the line to paste:

```json
{"id": "<rule or advisory>", "path": "<file>", "package": "<package, if one>", "reason": "<why it is acceptable>", "expires": "YYYY-MM-DD"}
```

The reason and the date are required, and after the date the check is red again. The entry may be part of the pull request that brings the finding in. Dismissing an alert in GitHub's Security tab does not turn the check green.

`.github/security-baseline.json` holds what was there when the scans came in. For CodeQL it holds alert numbers only. Those findings do not turn the check red; the summary of the weekly run lists them.

### Dependency updates

Dependabot checks the GitHub Actions that the workflows use once a week and opens a pull request for each one with a newer release, at most three at a time. It proposes a release only when it is at least 7 days old. Nothing merges by itself: updates of Actions always wait, so the owner merges each one. There are no other packages to update.

A security fix for an Action waits in the same way: until the next weekly run, and at least 7 days after its release. Whoever reads of a dangerous one updates its pin by hand.

### Left out

| Step | Why |
|---|---|
| Tests that launch the app | The `SpiralKitReferenceTests` bundle runs without the app, because the app does not start on iOS 27 yet. |
| Package publishing | A release is a tag. |
| Release framework scripts | They build distributable binaries, which the pipeline does not ship. |
| CodeQL for Objective-C | CodeQL does not read it. Xcode's analyzer does that part. |
| Minimum coverage | Coverage is reported without a required level: there are too few tests for a useful number. |

## Acknowledgments

The original implementation of [SpiralKit](http://digitalgeneralists.com/spiralkit) was influenced by [this post](http://www.effectiveui.com/blog/2011/12/02/how-to-build-a-simple-painting-app-for-ios/).  The final implementation is deeply spiked from the one provided in the article, but we want to give credit for the initial direction.

The Douglas-Peucker algorithm implementation methods in this framework are based on work from https://github.com/andreac/lineSmooth.

*Copyright © 2015 - 2023 [Digital Generalists, LLC.](http://digitalgeneralists.com)*
