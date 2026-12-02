;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.unit

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass UnitItemArrayFactory (JObject)
  ((f_commonSeps :initform nil)
   (f_basicColor :initform nil)
   (f_resources :initform nil)))

(defvar UnitItemArrayFactory.jcell_ITEMS :jnone)
(defun UnitItemArrayFactory.jstatic_ITEMS ()
  (when (eq UnitItemArrayFactory.jcell_ITEMS :jnone) (setf UnitItemArrayFactory.jcell_ITEMS (slot-value (CustomItemUtil.jm_getInstance_0) 'f_CUSTOM_ITEM_ARRAY)))
  UnitItemArrayFactory.jcell_ITEMS)
(defun (setf UnitItemArrayFactory.jstatic_ITEMS) (value) (setf UnitItemArrayFactory.jcell_ITEMS value))

    
(defun UnitItemArrayFactory.jnew_1 (_resources)
  (declare (ignorable _resources))
  (let ((this (make-instance 'UnitItemArrayFactory)))
    (UnitItemArrayFactory.jinit_1 this _resources)
    this))

(defun UnitItemArrayFactory.jinit_1 (this _resources)
  (declare (ignorable this _resources))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE))
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_resources) _resources)))
  this)

    
(unless (fboundp 'jm_createFlagItem_2) (defgeneric jm_createFlagItem_2 (this p1 p2)))
(defmethod jm_createFlagItem_2 ((this UnitItemArrayFactory) _flagResources _layerInterfaceFactoryInterface)
  (declare (ignorable this _flagResources _layerInterfaceFactoryInterface))
  (let (_name _index)
  (declare (ignorable _name _index))
    (block jreturn
        (setf _name (slot-value _flagResources 'f_NAME))
        (setf _index (JR.indexOf _name (slot-value (slot-value this 'f_commonSeps) 'f_SPACE)))
        (if (>= _index 0)
            (progn
            (setf _name (JR.substring _name _index))))
        (return-from jreturn (jm_createNamedFlagItem_3 this _flagResources _name _layerInterfaceFactoryInterface)))))

    
(unless (fboundp 'jm_createNamedFlagItem_3) (defgeneric jm_createNamedFlagItem_3 (this p1 p2 p3)))
(defmethod jm_createNamedFlagItem_3 ((this UnitItemArrayFactory) _flagResources _name _layerInterfaceFactoryInterface)
  (declare (ignorable this _flagResources _name _layerInterfaceFactoryInterface))
  (let (_IMAGE_CACHE _image _item)
  (declare (ignorable _IMAGE_CACHE _image _item))
    (block jreturn
        (setf _IMAGE_CACHE (GameFeatureImageCacheFactory.jm_getInstance_0))
        (setf _image (jm_getWithKey_1 _IMAGE_CACHE (slot-value _flagResources 'f_RESOURCE_ICON)))
        (setf _item (LayerInterfaceFactoryImageItem.jnew_7 _name _image (LcduiImageItem.jstatic_LAYOUT_DEFAULT) (slot-value _flagResources 'f_NAME) (slot-value this 'f_basicColor) (vector (RTSLayerTextAnimation.jnew_2 (slot-value (RTSGameStrings.jm_getInstance_0) 'f_DRAGGABLE) _image)) _layerInterfaceFactoryInterface))
        (return-from jreturn _item))))

    
(unless (fboundp 'jm_getItems_0) (defgeneric jm_getItems_0 (this)))
(defmethod jm_getItems_0 ((this UnitItemArrayFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (UnitItemArrayFactory.jstatic_ITEMS)))))

    
(unless (fboundp 'jm_getResources_0) (defgeneric jm_getResources_0 (this)))
(defmethod jm_getResources_0 ((this UnitItemArrayFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_resources)))))

    
(unless (fboundp 'jm_indexOf_1) (defgeneric jm_indexOf_1 (this p1)))
(defmethod jm_indexOf_1 ((this UnitItemArrayFactory) _basicGameResources)
  (declare (ignorable this _basicGameResources))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (length (slot-value this 'f_resources)) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (if (eq (aref (slot-value this 'f_resources) _index) _basicGameResources)
                (progn
                (return-from jreturn _index))))
                (setf _index (JR.i32 (- _index 1))))))
        (return-from jreturn (JR.i32 (- 1))))))
(JR.inheritStatics "UnitItemArrayFactory" "ItemArraySingletonFactoryInterface")


(JR.classPackage "UnitItemArrayFactory" "org.allbinary.game.layer.unit")

