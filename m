Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700441;
	b=I9D58O1xvwqSLslwdO53oRcxCs1WgTpFw1gslvBJ2Y7bNdGM+0ADBIZWvvuEQP7f7gVR
	 yDHXCsL7We0xev8cfb18xYUV0SudXfhMys5X8ttUcXv2PoREHm4Sj3IeBgMKMIORmE7oK
	 ZPg73QgfAGeMk+ND+NFpmy1DHuSamUASAa0MOHbC6aI4zreCA8QdgHa2qF/Ma/ArfRw1G
	 hU5/fbil/gLktZ7MlRdxic3lpIOWphfWWuHqe+Z2KEdrk/dbyPmt/d6Wj2if1QSpfp+d3
	 1F26L4wjEnbUTFpSBYB6tXu+U+dwqKQqSM4dOxxr5hPJI6m1u2r5ql2Qk41e1Zj5MXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=2XA3Stt4kfP9K9N9qBa3wnGcrc+uWm+5aeRWYl3da3w=;
	b=mdYCm1lmJHJHDW3dyDRlxQVuA90j7wf77hg53FnopwCiYroa8YcCw5j3UjEg0Cb7AH63
	 DJSWoTZivPqNtqnsEjB2wOJO5lQFJ4LEjcGpDwcR5DbYCX+B4HE0DgZXLI3hmF4e0R7hm
	 O8XhWtWprqb1ETJAt2Lh+IRoETO9Xb3o9NWxjctnk7CxwzPWLJAF3IFbTSUIgSLyxrCX4
	 jMTCGiENqX8yLKMJACMtcrxE2lNVHlprGcABEg8wMcZw6G4MzEXHnO4nD0FI+e6rcUaUW
	 K7t6MbXBt3143XETElw4lkmwr6LCFO4u6Q5bS79JH+vJKQ+dkYAe8glopWAy7mH5Reg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O1ze/EtA";
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620F7606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 620F7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1ze/EtA
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7dd8885b129so601542137.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700440; x=1798305240; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2XA3Stt4kfP9K9N9qBa3wnGcrc+uWm+5aeRWYl3da3w=;
        b=O1ze/EtAn6s9RujBNUB/aiUBtxd0J5kAw5aOyNCvl5WMC3yn8+57T5hcWNVekXT5eg
         fWaC+5GAlm0bdKgCaFYcQoc0NzsB1TTVx1nWD3v9qroKz6wQ2+FQg/dS5CjAoMEtNUMy
         fD2q/GIU2k7uVX0y/QayjguOhn++qyVpRu+F4u4zCJUbMd8vOlrKYu2/duwk9yOTph0Z
         UHNnQbMgNUYjsj9pZc4nOsKLg0YP6PFJuIrVctJGO2GqXPMvdVJosWPXzOA0cqtqxAkR
         670Txv4pLH0Q5Zd2rNUx7UqB7Hx6QOQEkR+HFRslIVM8BNhSU46Tr9LQSNTNCSWEzn1e
         qSLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700440; x=1798305240;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2XA3Stt4kfP9K9N9qBa3wnGcrc+uWm+5aeRWYl3da3w=;
        b=fhtVlu9qlJCkJktplQAbG9QPSmr4qrUZS3R3mkj9LOOuIeCdoUpvQ9iISHcYsEeGw5
         5LzbEG7LkMg/ENyT6uQvF8ibWIpZza5/bbYB/xpIkaFgvjyZOejQ/9nWuWRE55T+DBqt
         taIcaTLipCS4QP0CvQERNUxRg4UCnDgrzXyfjD3FEVMayoZU/np9un+vf+F5AVk7UPH1
         nK1Y2rALEVXpkU2BP73iBjTQ+qvY8opwzSKsxeGXS7KnjYRU01RnTIxR3rC/GTRZnyj2
         /GPr9CGsyVBrpNVW/WwVwNK2iabumW4Q4H5AVGMvkrTWvydIvEmI37Niy9n38I6EOYFA
         V9NQ==
X-Forwarded-Encrypted: i=1; AL+hErFO/eu7hheUPBQBzGvyrWWCnh0T08mWe62Iu0fioI0+UmSK4p2pNiMDubPpFSelQSAJWENMpwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVjJgsIIxoA+I1PhA5BQ3WaiBWCeZXYoMnEtGO0Z+ejqA2ANu8
	IlGYIc1i9aS79O++/3CfnjBwP959AGPWA3/Mlw9lK5Hl7vPsWtG5PlNK
X-Gm-Gg: AZFdTZclMG40XHiH8wVyvGn+/TxMctiXkye4M21qjddJYd1oB5sWxsLoGWtrkAcKTeL
	mm+lkqfUPON0zsV/2ckz/ZGs0+PK1fflcM9OQ/3NkvSxSE4y8jbrFTR38WUfLPXs1M2VFKeMDfI
	JpIgNKnQolzGEFKUkGZOFQ9qS4Iy1/IpBugDR27EJKU/hrdwF1542Sv3WWctoD/3mgxFfLlEFI+
	jYMJeOvzeLW+/RSVw+pjGBqO5tdLWHIEM+BqovlZmZFrH/xONW0XG8iAR3W6tI/SOL+BkfhxJpY
	yJ0o8p5XB6ZjxumsETFnQRHny5rTv4H8MxXOFr6HsyvP9urlQPWCZkgRoLiULCg9MbJ8PVssHgJ
	s33lQUjVRnMNGa7W95SwpGvyZrfDyrFlDgiqF39Wh4uBFSh4ciNr3K8rcP9jlLy63ezCXzbTXIq
	8XoIkaaxOUXRKZoylP9eaI4po8Jq9dOnKoxISyR+Nzs7qZk8L/kUFcpEQ49gfY08rpQpPcp+XA9
	vwkyrSv8XlNAkUu8KCAFjO0bwno2FDFsQ14spJISav0KTs6yk6DgHJZUzqyLJQKoEneInc2cX/k
	oZKm9L0xcqUMs7wJ9A3jE1RSf6JsAUmrRTrGbufDzgn8VxywAka/YZ4taPwcpl+9aWOJOHn5uf5
	R92B1to1c484XB9rF+ZVcwLVayQ9pwb0eP4Bda4NebwBGlapVBGbPzlE=
X-Received: by 2002:a05:6102:6a85:b0:7d8:70b0:6b08 with SMTP id ada2fe7eead31-7dd908f8709mr335484137.8.1797700439898;
        Sat, 19 Dec 2026 09:13:59 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908fb1b3sm641494137.10.2026.12.19.09.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:13:58 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 19 Dec 2026 09:13:56 -0800
Message-Id: <DNOVMBKY3OGU.3G5FE7701Y9L0@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Nikolay Aleksandrov"
 <razor@blackwall.org>, <bpf@vger.kernel.org>
Cc: "Jakub Kicinski" <kuba@kernel.org>, "Jesper Dangaard Brouer"
 <hawk@kernel.org>, "Stanislav Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "Mykola Lysenko" <mykolal@meta.com>, "Willem
 de Bruijn" <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP
 attachment
In-Reply-To: <877bh5ckiu.fsf@toke.dk>
References: <20261217134102.1002987-1-razor@blackwall.org> <87h5gb948d.fsf@toke.dk> <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org> <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net> <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com> <877bh5ckiu.fsf@toke.dk>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 08:17 AM Toke Høiland-Jørgensen <toke@kernel.org> wrote:
> Since both modes clearly have value in different deployments, how about
> we just support both? An attach mode flag (BPF_F_CHAIN_ON_PASS?) can
> select between them, and dispatcher code can chain or abort based on the
> return code and the flag;

I like it. You meant something like:

  if (act == XDP_NEXT || (act == XDP_PASS && chain_on_pass))
          continue;
  return act;

> We can introduce the same flag for TCX attachments[0] to
> make the API consistent and be able to reuse the same multiprog
> dispatcher later on.

Let's not. tc progs had TC_ACT_UNSPEC long before tcx.
No need to add uapi just for symmetry.

> This also has the added benefit that XDP programs attached via the
> existing APIs (whether netlink or bpf_link) become just another program
> in the chain, attached as if it set BPF_F_AFTER|BPF_F_CHAIN_ON_PASS, and
> mprog-aware applications can attach before or after them however they
> like.

I'd rather keep the legacy prog last and its verdict final.
Those apps didn't opt in and have no way to ask for a position,
so the order would depend on who attached first.


Nik, Daniel,

does that work for you? If so, for v4 pls:

- add the flag in this series, so that no kernel has XDP mprog
  without it.

- keep it in bpf_mprog_entry (u64 bitmap?), so it's swapped together
  with the prog array. It cannot be in the prog, since the same prog
  can be attached elsewhere with different flags. The fast path cannot
  get it from the link either, since cp_items is memmove-d in place.

- report it in link_attach_flags and in bpftool. bpf_mprog_query()
  always returns 0 there today. Admins need to see whose XDP_PASS
  ends the chain.

Does it make sense?
Also how would it fit future xdp_dispatcher-like optimization?

