;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.graphics.geography.pathfinding

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BasicGeographicMapExtractedPathsCacheFactory (BaseBasicArrayListCache)
  ((f_maxConcurrentPaths :initform 0)
   (f_maxPaths :initform 0)))

(defvar BasicGeographicMapExtractedPathsCacheFactory.jcell_instance :jnone)
(defun BasicGeographicMapExtractedPathsCacheFactory.jstatic_instance ()
  (when (eq BasicGeographicMapExtractedPathsCacheFactory.jcell_instance :jnone) (setf BasicGeographicMapExtractedPathsCacheFactory.jcell_instance (BasicGeographicMapExtractedPathsCacheFactory.jnew_0)))
  BasicGeographicMapExtractedPathsCacheFactory.jcell_instance)
(defun (setf BasicGeographicMapExtractedPathsCacheFactory.jstatic_instance) (value) (setf BasicGeographicMapExtractedPathsCacheFactory.jcell_instance value))

    
(defun BasicGeographicMapExtractedPathsCacheFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (BasicGeographicMapExtractedPathsCacheFactory.jstatic_instance)))))

    
(defun BasicGeographicMapExtractedPathsCacheFactory.jnew_0 ()
  (let ((this (make-instance 'BasicGeographicMapExtractedPathsCacheFactory)))
    (BasicGeographicMapExtractedPathsCacheFactory.jinit_0 this)
    this))

(defun BasicGeographicMapExtractedPathsCacheFactory.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BaseBasicArrayListCache" 0 this)
    
    
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this BasicGeographicMapExtractedPathsCacheFactory) _maxConcurrentPaths _maxPaths)
  (declare (ignorable this _maxConcurrentPaths _maxPaths))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (if (/= _maxConcurrentPaths (slot-value this 'f_maxConcurrentPaths))
            (progn
            (progn
                (setf _index _maxConcurrentPaths)
                (block jbreak (loop while (>= _index (slot-value this 'f_maxConcurrentPaths)) do
                    (block jcontinue
                (jm_add_1 (slot-value this 'f_list) (BasicArrayListS.jnew_1 _maxPaths)))
                    (setf _index (JR.i32 (- _index 1))))))
            (setf (slot-value this 'f_maxConcurrentPaths) _maxConcurrentPaths)))
        (setf (slot-value this 'f_maxPaths) _maxPaths))))

    
(unless (fboundp 'jm_getPaths_0) (defgeneric jm_getPaths_0 (this)))
(defmethod jm_getPaths_0 ((this BasicGeographicMapExtractedPathsCacheFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (> (jm_size_0 (slot-value this 'f_list)) 0)
            (progn
            (return-from jreturn (jm_removeAt_1 (slot-value this 'f_list) 0)))
            (progn
            (return-from jreturn (BasicArrayListS.jnew_1 (slot-value this 'f_maxPaths))))))))

    
(unless (fboundp 'jm_release_1) (defgeneric jm_release_1 (this p1)))
(defmethod jm_release_1 ((this BasicGeographicMapExtractedPathsCacheFactory) _list)
  (declare (ignorable this _list))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (jm_release_1 (BasicGeographicMapExtractedPathCacheFactory.jm_getInstance_0) (jm_get_1 _list _index)))
                (setf _index (JR.i32 (- _index 1))))))
        (jm_clear_0 _list)
        (jm_add_1 (slot-value this 'f_list) _list))))
(JR.inheritStatics "BasicGeographicMapExtractedPathsCacheFactory" "BaseBasicArrayListCache")


(JR.classPackage "BasicGeographicMapExtractedPathsCacheFactory" "org.allbinary.media.graphics.geography.pathfinding")

