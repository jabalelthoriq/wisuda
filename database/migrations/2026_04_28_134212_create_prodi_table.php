<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('prodi', function (Blueprint $table) {
            $table->id();
            $table->string('prodi', 100)->nullable();
            $table->string('singkatan', 10)->nullable();
            $table->unsignedBigInteger('jurusan')->nullable();
            $table->integer('active')->nullable();
            $table->integer('urut')->default(1);

            $table->timestamps();

            // optional foreign key
            $table->foreign('jurusan')
                ->references('id')
                ->on('jurusan')
                ->onDelete('set null');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('prodi');
    }
};