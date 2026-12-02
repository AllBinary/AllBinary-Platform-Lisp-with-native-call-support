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
;;;; package org.allbinary.game.layer.capital.event

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass CapitalEventHandlerFactory (JObject)
  ())

(defvar CapitalEventHandlerFactory.jclinit_state nil)
(defun CapitalEventHandlerFactory.jclinit ()
  (unless CapitalEventHandlerFactory.jclinit_state
    (setf CapitalEventHandlerFactory.jclinit_state t)
    (CapitalEventHandlerFactory.jinitializer))
  nil)

(defvar CapitalEventHandlerFactory.jcell_capitalEventHandlerArray :jnone)
(defun CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray ()
  (CapitalEventHandlerFactory.jclinit)
  (when (eq CapitalEventHandlerFactory.jcell_capitalEventHandlerArray :jnone) (setf CapitalEventHandlerFactory.jcell_capitalEventHandlerArray (JR.newArray nil 10)))
  CapitalEventHandlerFactory.jcell_capitalEventHandlerArray)
(defun (setf CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray) (value)
  (CapitalEventHandlerFactory.jclinit) (setf CapitalEventHandlerFactory.jcell_capitalEventHandlerArray value))

(defun CapitalEventHandlerFactory.jnew_0 ()
  (CapitalEventHandlerFactory.jclinit)
  (let ((this (make-instance 'CapitalEventHandlerFactory)))
    (CapitalEventHandlerFactory.jinit_0 this)
    this))

(defun CapitalEventHandlerFactory.jinit_0 (this)
  this)

    
(defun CapitalEventHandlerFactory.jinitializer ()
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (length (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray)) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf (aref (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray) _index) (CapitalEventHandler.jnew_0)))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(defun CapitalEventHandlerFactory.jm_getInstance_1 (_groupInterface)
  (declare (ignorable _groupInterface))
  (let (_groupId)
  (declare (ignorable _groupId))
    (block jreturn
        (setf _groupId (jm_getGroupId_0 _groupInterface))
        (return-from jreturn (aref (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray) _groupId)))))

    
(defun CapitalEventHandlerFactory.jm_removeAll_0 ()
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (length (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray)) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (jm_removeAllListeners_0 (aref (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray) _index)))
                (setf _index (JR.i32 (- _index 1)))))))))


(JR.classPackage "CapitalEventHandlerFactory" "org.allbinary.game.layer.capital.event")

