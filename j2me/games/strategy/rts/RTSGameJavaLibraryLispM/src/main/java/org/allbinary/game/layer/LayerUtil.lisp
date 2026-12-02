;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass LayerUtil (JObject)
  ())

(defvar LayerUtil.jcell_HASHTABLE :jnone)
(defun LayerUtil.jstatic_HASHTABLE ()
  (when (eq LayerUtil.jcell_HASHTABLE :jnone) (setf LayerUtil.jcell_HASHTABLE "Hashtable: "))
  LayerUtil.jcell_HASHTABLE)
(defun (setf LayerUtil.jstatic_HASHTABLE) (value) (setf LayerUtil.jcell_HASHTABLE value))

(defun LayerUtil.jnew_0 ()
  (let ((this (make-instance 'LayerUtil)))
    (LayerUtil.jinit_0 this)
    this))

(defun LayerUtil.jinit_0 (this)
  this)

    
(defun LayerUtil.jm_toString_4 (_hashtable _x _y _z)
  (declare (ignorable _hashtable _x _y _z))
  (let (_commonSeps _positionStrings _stringBuffer)
  (declare (ignorable _commonSeps _positionStrings _stringBuffer))
    (block jreturn
        (setf _commonSeps (CommonSeps.jm_getInstance_0))
        (setf _positionStrings (PositionStrings.jm_getInstance_0))
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (LayerUtil.jstatic_HASHTABLE))
        (jm_append_1 _stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) _hashtable))
        (jm_append_1 _stringBuffer (slot-value _commonSeps 'f_SPACE))
        (jm_append_1 _stringBuffer (slot-value _positionStrings 'f_X_LABEL))
        (jm_appendint_1 _stringBuffer _x)
        (jm_append_1 _stringBuffer (slot-value _commonSeps 'f_SPACE))
        (jm_append_1 _stringBuffer (slot-value _positionStrings 'f_Y_LABEL))
        (jm_appendint_1 _stringBuffer _y)
        (jm_append_1 _stringBuffer (slot-value _commonSeps 'f_SPACE))
        (jm_append_1 _stringBuffer (slot-value _positionStrings 'f_Z_LABEL))
        (jm_appendint_1 _stringBuffer _z)
        (return-from jreturn (jm_toString_0 _stringBuffer)))))


(JR.classPackage "LayerUtil" "org.allbinary.game.layer")

