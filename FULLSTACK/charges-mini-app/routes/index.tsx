import { useSignal } from "@preact/signals";
import Header from "../islands/Header.tsx";
import Footer from "../islands/Footer.tsx";

export default function Home() {
  const count = useSignal(3);
  return (
    <div class="px-4 py-8 bg-[#86efac]">
    <Header />
      <div class="max-w-screen-md mx-auto flex flex-col items-center justify-center">
      	CONTENT TO COME
      </div>
      <Footer />
    </div>
  );
}
