<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('jurusan', function (Blueprint $table) {
            $table->id();
            $table->string('jurusan', 40)->nullable();
            $table->string('singkatan', 5)->nullable();
            $table->string('code', 1)->nullable();
            $table->string('chief', 100)->nullable();
            $table->integer('session')->default(1);

            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('jurusan');
    }
};