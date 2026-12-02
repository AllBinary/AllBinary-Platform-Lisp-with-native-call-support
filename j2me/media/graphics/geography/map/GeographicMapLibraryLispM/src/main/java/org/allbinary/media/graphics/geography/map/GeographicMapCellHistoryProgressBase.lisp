;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass GeographicMapCellHistoryProgressBase (JObject)
  ())

(defvar GeographicMapCellHistoryProgressBase.jcell_instance :jnone)
(defun GeographicMapCellHistoryProgressBase.jstatic_instance ()
  (when (eq GeographicMapCellHistoryProgressBase.jcell_instance :jnone) (setf GeographicMapCellHistoryProgressBase.jcell_instance (GeographicMapCellHistoryProgressBase.jnew_0)))
  GeographicMapCellHistoryProgressBase.jcell_instance)
(defun (setf GeographicMapCellHistoryProgressBase.jstatic_instance) (value) (setf GeographicMapCellHistoryProgressBase.jcell_instance value))

    
(defun GeographicMapCellHistoryProgressBase.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GeographicMapCellHistoryProgressBase.jstatic_instance)))))

    
(defun GeographicMapCellHistoryProgressBase.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellHistoryProgressBase)))
    (GeographicMapCellHistoryProgressBase.jinit_0 this)
    this))

(defun GeographicMapCellHistoryProgressBase.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this GeographicMapCellHistoryProgressBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isAnyProgress_0) (defgeneric jm_isAnyProgress_0 (this)))
(defmethod jm_isAnyProgress_0 ((this GeographicMapCellHistoryProgressBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "GeographicMapCellHistoryProgressBase" "org.allbinary.media.graphics.geography.map")

