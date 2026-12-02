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

(defclass UnitGameResources (BasicGameResources)
  ((f_NAME :initform nil)
   (f_RESOURCE_ICON_ANIMATION :initform nil)
   (f_RESOURCE_ICON_BUILD :initform nil)
   (f_RESOURCE_ICON :initform nil)
   (f_ICON_SIZE :initform nil)))

(defvar UnitGameResources.jcell_ICON :jnone)
(defun UnitGameResources.jstatic_ICON ()
  (when (eq UnitGameResources.jcell_ICON :jnone) (setf UnitGameResources.jcell_ICON "_icon"))
  UnitGameResources.jcell_ICON)
(defun (setf UnitGameResources.jstatic_ICON) (value) (setf UnitGameResources.jcell_ICON value))

(defvar UnitGameResources.jcell_BUILD :jnone)
(defun UnitGameResources.jstatic_BUILD ()
  (when (eq UnitGameResources.jcell_BUILD :jnone) (setf UnitGameResources.jcell_BUILD "_build"))
  UnitGameResources.jcell_BUILD)
(defun (setf UnitGameResources.jstatic_BUILD) (value) (setf UnitGameResources.jcell_BUILD value))

(defvar UnitGameResources.jcell_DESTROY :jnone)
(defun UnitGameResources.jstatic_DESTROY ()
  (when (eq UnitGameResources.jcell_DESTROY :jnone) (setf UnitGameResources.jcell_DESTROY "_destroy"))
  UnitGameResources.jcell_DESTROY)
(defun (setf UnitGameResources.jstatic_DESTROY) (value) (setf UnitGameResources.jcell_DESTROY value))

(defvar UnitGameResources.jcell_ICON_BUILD :jnone)
(defun UnitGameResources.jstatic_ICON_BUILD ()
  (when (eq UnitGameResources.jcell_ICON_BUILD :jnone) (setf UnitGameResources.jcell_ICON_BUILD (JR.concat "_icon" (UnitGameResources.jstatic_BUILD))))
  UnitGameResources.jcell_ICON_BUILD)
(defun (setf UnitGameResources.jstatic_ICON_BUILD) (value) (setf UnitGameResources.jcell_ICON_BUILD value))

    
(defun UnitGameResources.jnew_0 ()
  (let ((this (make-instance 'UnitGameResources)))
    (UnitGameResources.jinit_0 this)
    this))

(defun UnitGameResources.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BasicGameResources" 0 this)
    (setf (slot-value this 'f_NAME) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_RESOURCE_ICON_ANIMATION) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_RESOURCE_ICON_BUILD) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_RESOURCE_ICON) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ICON_SIZE) "_64_by_64.png")
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_append_2) (defgeneric jm_append_2 (this p1 p2)))
(defmethod jm_append_2 ((this UnitGameResources) _ROOT _sizeString)
  (declare (ignorable this _ROOT _sizeString))
  (let (_string)
  (declare (ignorable _string))
    (block jreturn
        (call-next-method this _ROOT _sizeString)
        (setf _string (jm_getName_0 (GameGraphicsResourceUtil.jm_getInstance_0)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (UnitGameResources.jstatic_DESTROY))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _sizeString)
        (setf (slot-value this 'f_RESOURCE_DESTROY) (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (UnitGameResources.jstatic_ICON))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _ROOT)
        (setf (slot-value this 'f_RESOURCE_ICON_ANIMATION) (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (UnitGameResources.jstatic_ICON))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (slot-value this 'f_ICON_SIZE))
        (setf (slot-value this 'f_RESOURCE_ICON) (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (UnitGameResources.jstatic_ICON_BUILD))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) _string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) (slot-value this 'f_ICON_SIZE))
        (setf (slot-value this 'f_RESOURCE_ICON_BUILD) (JR.toString (BasicGameResources.jstatic_stringBuffer))))))

    
(unless (fboundp 'jm_getString_0) (defgeneric jm_getString_0 (this)))
(defmethod jm_getString_0 ((this UnitGameResources))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            (return-from jreturn (jm_getStringForFeature_1 (GameGraphicsResourceUtil.jm_getInstance_0) (slot-value (GraphicsFeatureFactory.jm_getInstance_0) 'f_SPRITE_QUARTER_ROTATION_GRAPHICS))))
            (progn
            (return-from jreturn (call-next-method this)))))))
(JR.inheritStatics "UnitGameResources" "BasicGameResources")


(JR.classPackage "UnitGameResources" "org.allbinary.game.layer.unit")

