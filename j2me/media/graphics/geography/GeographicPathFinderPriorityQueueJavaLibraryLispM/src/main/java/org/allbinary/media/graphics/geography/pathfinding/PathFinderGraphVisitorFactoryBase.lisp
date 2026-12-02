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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PathFinderGraphVisitorFactoryBase (JObject)
  ())

(defun PathFinderGraphVisitorFactoryBase.jnew_0 ()
  (let ((this (make-instance 'PathFinderGraphVisitorFactoryBase)))
    (PathFinderGraphVisitorFactoryBase.jinit_0 this)
    this))

(defun PathFinderGraphVisitorFactoryBase.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this PathFinderGraphVisitorFactoryBase) _geographicMapInterface)
  (declare (ignorable this _geographicMapInterface))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "PathFinderGraphVisitorFactoryBase" "org.allbinary.media.graphics.geography.pathfinding")

