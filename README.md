# flutter_mvvm_inject

MVVM Example with `inject_flutter` and Flutter ECS

## Getting Started

### Local Flutter ECS

Flutter ECS appeared to have some changes on its main branch in source control that are unreleased, so I decided
to base this work directly off what's in the Flutter ECS repo.  This setup assumes that `flutter_event_component_system`
is cloned next to this repo, sharing the same parent directory.  See `pubspec.yaml` lines 17-18.

### Setup

After cloning this repo, run the following command to get the dependencies:

```shell
flutter pub get
```

Then use the `build_runner` tool to generate the necessary code:

```shell
dart run build_runner build
```

This project is currently set up to deploy on the web, or as a MacOS desktop application. 
To run as a web application, use:

```shell
flutter run -d chrome
```

## Notes Regarding inject_flutter and Flutter ECS Integration

The `GlobalCounterIncrementedEvent`, `GlobalCounterComponent`, and `GlobalCounterSystem` instances are created by
`inject_flutter`.  The `GlobalCounterIncrementedEvent` instance is injected into the `SteppedCounterViewModel` instance
and is triggered as part of the button click handler.  As an aside, I also tried injecting the `GlobalCounterComponent`
into the `SteppedCounterViewModel` instance, and updated component directly from there, and it worked as expected, with
global counter being rebuilt when the component value was updated.

The unit tests use real instances of the Flutter ECS classes.  I experimented with using mocks, as mocking dependencies
is normally what I do.  But the Event and Component classes are so simple and singular-focused that it made sense just to 
use real instances.

The biggest departure from "normal" Flutter ECS is that `getEntity` or `getSystem` functions are not used, because the 
instances are injected directly.  In `GlobalCounterSystem`, both the `GlobalCounterComponent` and `GlobalCounterIncrementedEvent`
instances are injected directly into the `GlobalCounterSystem` constructor.  In this case the `SteppedCalculator` is overkill
because it's so simple, but I wanted to demonstrate how stateless services can be used to handle business logic with the 
Flutter ECS classes strictly handling state.

You can see that the Flutter ECS classes are all annotated with `@singleton` which tells the `inject_flutter` tool to 
generate a singleton instance of the class that is always reused.

An instance of `ECSManager` is created via `inject_flutter` in the `ECSModule` and injected into the `App` widget.  We do this
so that the `ECSManager` is initialized before the rest of the Flutter app is initialized.  Note that
while the `ECSManager` instance injected into `App` is unused there, it is created using the same name and set of features
that would otherwise be created by the `ECSScope`. Since we use the same name, the ECS boostrap code will reuse the 
`ECSManager` instance that was created by `inject_flutter`.

`GlobalCounterSystem` has a unit test that verifies that the `GlobalCounterComponent` instance is updated correctly.

All unit tests pass.

