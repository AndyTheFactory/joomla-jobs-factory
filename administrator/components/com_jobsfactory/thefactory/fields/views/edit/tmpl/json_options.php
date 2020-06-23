<?php



$reg = new JRegistry($this->field->getOptions());
echo $reg->toString('JSON');
