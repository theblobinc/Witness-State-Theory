<?php
namespace Concrete\Package\WitnessStateLab;
use Concrete\Core\Package\Package;
use Concrete\Core\Page\Page;
use Concrete\Core\Page\Single;
class Controller extends Package
{
    protected $pkgHandle = 'witness_state_lab';
    protected $appVersionRequired = '9.0.0';
    protected $pkgVersion = '0.2.0';
    public function getPackageName(): string { return t('Witness State Lab'); }
    public function getPackageDescription(): string { return t('Interactive weighted-polygon witness explorer for WSQIT: typed witness records, exact rational decoding, and the collapse to the observable.'); }
    public function install()
    {
        $parent = Page::getByPath('/projects');
        if (!$parent || $parent->isError()) {
            throw new \RuntimeException('The /projects parent page must exist before installing Witness State Lab.');
        }
        $existing = Page::getByPath('/projects/witness-state-lab');
        if ($existing && !$existing->isError()) {
            throw new \RuntimeException('The /projects/witness-state-lab path is already occupied. No existing page was changed.');
        }
        $pkg = parent::install();
        $page = Single::add('/projects/witness-state-lab', $pkg);
        if (!$page || $page->isError()) {
            throw new \RuntimeException('Could not register the Witness State Lab single page.');
        }
        $page->update(['cName' => 'Witness State Lab']);
        return $pkg;
    }
}
