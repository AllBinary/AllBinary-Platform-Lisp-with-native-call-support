;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.media.graphics.geography.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ColorFromEventUtil (JObject)
  ((f_YELLOW :initform nil)
   (f_COLOR_INT :initform 0)))

(defvar ColorFromEventUtil.jcell_instance :jnone)
(defun ColorFromEventUtil.jstatic_instance ()
  (when (eq ColorFromEventUtil.jcell_instance :jnone) (setf ColorFromEventUtil.jcell_instance (ColorFromEventUtil.jnew_0)))
  ColorFromEventUtil.jcell_instance)
(defun (setf ColorFromEventUtil.jstatic_instance) (value) (setf ColorFromEventUtil.jcell_instance value))

(defun ColorFromEventUtil.jnew_0 ()
  (let ((this (make-instance 'ColorFromEventUtil)))
    (ColorFromEventUtil.jinit_0 this)
    this))

(defun ColorFromEventUtil.jinit_0 (this)
    (setf (slot-value this 'f_YELLOW) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_YELLOW))
    (setf (slot-value this 'f_COLOR_INT) (jm_intValue_0 (slot-value this 'f_YELLOW)))
  this)

    
(defun ColorFromEventUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ColorFromEventUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getForegroundColor_1) (defgeneric jm_getForegroundColor_1 (this p1)))
(defmethod jm_getForegroundColor_1 ((this ColorFromEventUtil) _gameCanvasInterface)
  (declare (ignorable this _gameCanvasInterface))
  (let (_color _geographicMapCompositeInterface _geographicMapInterface _foregroundBasicColor)
  (declare (ignorable _color _geographicMapCompositeInterface _geographicMapInterface _foregroundBasicColor))
    (block jreturn
        (setf _color (slot-value this 'f_YELLOW))
        (setf _geographicMapCompositeInterface (jm_getLayerManager_0 _gameCanvasInterface))
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (if (not (null _geographicMapInterface))
            (progn
            (setf _foregroundBasicColor (jm_getForegroundBasicColor_0 _geographicMapInterface))
            (setf _color _foregroundBasicColor)))
        (return-from jreturn _color))))


(JR.classPackage "ColorFromEventUtil" "org.allbinary.media.graphics.geography.map")

