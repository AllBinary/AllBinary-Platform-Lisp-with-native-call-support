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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RaceTracksPathPrinter (JObject)
  ())

(defun RaceTracksPathPrinter.jnew_0 ()
  (let ((this (make-instance 'RaceTracksPathPrinter)))
    (RaceTracksPathPrinter.jinit_0 this)
    this))

(defun RaceTracksPathPrinter.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_printPath_1) (defgeneric jm_printPath_1 (this p1)))
(defmethod jm_printPath_1 ((this RaceTracksPathPrinter) _list)
  (declare (ignorable this _list))
  (let (_size _anyType _index)
  (declare (ignorable _size _anyType _index))
    (block jreturn
        (setf _size (jm_size_0 _list))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _anyType (jm_get_1 _list _index))
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "pathList.add(cellPositionFactory.getInstance") (JR.toString _anyType)) ");")) this "printPath"))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_printPaths_1) (defgeneric jm_printPaths_1 (this p1)))
(defmethod jm_printPaths_1 ((this RaceTracksPathPrinter) _list)
  (declare (ignorable this _list))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
        (setf _size (jm_size_0 _list))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (JR.println (jm_toString_0 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) " Path ") _index) (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP))))
            (jm_printPath_1 this (jm_get_1 _list _index)))
                (setf _index (JR.i32 (+ _index 1)))))))))


(JR.classPackage "RaceTracksPathPrinter" "org.allbinary.media.graphics.geography.map.racetrack")

