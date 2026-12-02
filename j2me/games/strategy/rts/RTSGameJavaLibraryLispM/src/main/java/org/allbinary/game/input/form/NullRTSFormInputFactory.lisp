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
;;;; package org.allbinary.game.input.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass NullRTSFormInputFactory (JObject)
  ())

(defvar NullRTSFormInputFactory.jcell_SINGLETON :jnone)
(defun NullRTSFormInputFactory.jstatic_SINGLETON ()
  (when (eq NullRTSFormInputFactory.jcell_SINGLETON :jnone) (setf NullRTSFormInputFactory.jcell_SINGLETON (RTSFormInput.jnew_1 (slot-value (BasicGroupFactory.jm_getInstance_0) 'f_NONE_ARRAY))))
  NullRTSFormInputFactory.jcell_SINGLETON)
(defun (setf NullRTSFormInputFactory.jstatic_SINGLETON) (value) (setf NullRTSFormInputFactory.jcell_SINGLETON value))

(defun NullRTSFormInputFactory.jnew_0 ()
  (let ((this (make-instance 'NullRTSFormInputFactory)))
    (NullRTSFormInputFactory.jinit_0 this)
    this))

(defun NullRTSFormInputFactory.jinit_0 (this)
  this)

    
(defun NullRTSFormInputFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (NullRTSFormInputFactory.jstatic_SINGLETON)))))


(JR.classPackage "NullRTSFormInputFactory" "org.allbinary.game.input.form")

