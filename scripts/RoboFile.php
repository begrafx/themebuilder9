<?php

use  JoeStewart\RoboDrupalVM\Task\Vm;

class RoboFile extends \Robo\Tasks
{

    use \Mediacurrent\CiScripts\Task\loadTasks;
    use \Mediacurrent\CiScripts\Command\Console;
    use \Mediacurrent\CiScripts\Command\Ddev;
    use \Mediacurrent\CiScripts\Command\Drush;
    use \Mediacurrent\CiScripts\Command\Database;
    use \Mediacurrent\CiScripts\Command\Project;
    use \Mediacurrent\CiScripts\Command\Release;
    use \Mediacurrent\CiScripts\Command\Site;
    use \Mediacurrent\CiScripts\Command\Theme;
    use \Mediacurrent\CiScripts\Command\Vagrant;
    use \Boedah\Robo\Task\Drush\loadTasks;
    use \JoeStewart\RoboDrupalVM\Task\loadTasks;

    private $vm;
    private $configuration;

    private $drupalvm_package;

    public function __construct() {

      $this->drupalvm_package = 'mediacurrent/mis_vagrant';

      $this->vm = New Vm();
      $this->configuration = $this->vm->configuration;
    }

    /**
     * Run PHPUnit Unit tests, Unit only, on custom modules.
     */
    public function testPhpUnitCustomModulesTestsUnit()
    {
        $this->stopOnFail(true);
        $this->taskPhpUnit($this->_getProjectRoot() . '/vendor/bin/phpunit')
            ->option('disallow-test-output')
            ->option('strict-coverage')
            ->option('-v')
            ->option('-d error_reporting=-1')
            ->option('--filter "Unit"')
            ->configFile($this->_getProjectRoot() . '/tests/phpunit/phpunit.xml')
            ->arg($this->_getProjectRoot() . '/web/modules/custom')
            ->run();
    }

    /**
     * Run PHPUnit Kernel and Functional tests on custom modules.
     */
    public function testPhpUnitCustomModulesTestsKernel()
    {
        $this->stopOnFail(true);
        $this->taskPhpUnit($this->_getProjectRoot() . '/vendor/bin/phpunit')
          ->option('disallow-test-output')
          ->option('strict-coverage')
          ->option('-v')
          ->option('-d error_reporting=-1')
          ->option('--filter "/Kernel|Functional/"')
          ->configFile($this->_getProjectRoot() . '/tests/phpunit/phpunit.xml')
          ->arg($this->_getProjectRoot() . '/web/modules/custom')
          ->run();
    }

    /**
     * Run PHPUnit tests, all types, on custom modules using DDEV-Local config.
     *
     * @param string $test
     *   Relative path to a single test file. eg. module_name/tests/src/Kernel/JournalQueueTest.php
     */
    public function testPhpUnitCustomModulesLocal($test = '')
    {
        $this->stopOnFail(true);
        $root = $this->_getProjectRoot();
        $task = $this->taskPhpUnit($this->_getProjectRoot() . '/vendor/bin/phpunit')
            ->option('disallow-test-output')
            ->option('strict-coverage')
            ->option('-v')
            ->option('-d error_reporting=-1')
            ->configFile($this->_getProjectRoot() . '/tests/phpunit/phpunit-local.xml')
            ->arg($root . '/web//modules/custom');

        if (!empty($test)) {
            // Run a specific test.
            $task->arg($root . '/web/modules/custom/' . $test);
        }

        $task->run();
    }

    /**
     * Run tests on changes to custom modules.
     *
     * Use during development to continuously run tests for any change in
     * web/modules/custom.
     */
    public function watchCustomModules()
    {
        $this->taskWatch()->monitor($this->_getProjectRoot() . '/web/modules/custom', function () {
            $this->testPhpUnitCustomModulesTests();
        })->run();
    }

    public function _getProjectRoot($project_root =  null) {
      if(!$project_root) {
        $project_root = __DIR__ . '/../';
      }
      return realpath($project_root);
    }
}
