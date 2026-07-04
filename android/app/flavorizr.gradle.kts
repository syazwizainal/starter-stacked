import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.uniconfess.staging"
            resValue(type = "string", name = "app_name", value = "UniConfess Staging")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.uniconfess.uc"
            resValue(type = "string", name = "app_name", value = "UniConfess")
        }
    }

    buildFeatures.resValues = true
}