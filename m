Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672121;
	b=5AQb3C1enak06fhOxx6JGR2eemcPYkGiDsNyuG6lVfKoOIc60m0r8iOoEfIusJiPFOKg
	 GLpdipfHqJfKeh52o18X3UW1kLfze9YmgzzImRP1Ed1Ake5CzAzK13nmcDdENZwol+aCL
	 UvO5aHxpXAz6vG+7lzJG1ygchnCKFtDxNMAWScChx1O+iAmXfcqs+nekTwJLAa7sLqziE
	 FybGj8nTjGeK7VDa/CeOg55jGZ50TI+lZ7B1LaTlB8cCU+X8ddAIXuS9RKV3hnq4SPAq7
	 9TAB1gZtJ+yOSImrSwAy8tmL9szq6DaBxYNZSBGtpUCOoX4va+hzKTvrVBdW0Ul0/5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=mClII07PExfyTjTo8sz/non2cv5mL0MBahmuvdPQm0M=;
	b=KP85fQh8yYBaGKhQQ0jBl9AeIm15z3ZtCX5mQqJdcSxOqs/oceADj0TB/BdxD4Y7pNK7
	 sns8P/2RYXlkRtT59T73ZI6q1OJkMH/i/x5dd+SlxHmBHKSjSIrNMUVO6e9I5P8a4cILQ
	 /2HMwUJ0qebUtxSJWO1vqWkrmWFNNZTADRnziiEJKjJrYQD1gmVt3HtPMPkoD6v3UCDfk
	 YP7wYwgHkPAxGk3y2XvpIhZbUzj1pNotBoeGCkJTLm2SMyb9QOgTiz9Jv3mukWWBVJvtY
	 9yQsTFFNH1ObWx0Ve2k6j/jOb11APARXP5xzZlfGPDHDCPPlpP8pKHXMekpq+8EkrXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KX0b89U+;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E87C606A680
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E87C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KX0b89U+
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-98301b325c4so985274241.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672120; x=1797276920; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mClII07PExfyTjTo8sz/non2cv5mL0MBahmuvdPQm0M=;
        b=KX0b89U+7xafl35g+GumVwUDYZtiN1w5RP4v7+yPiT5BfiT5YNhasEn77mgm/lTJ+o
         qVD3PsRjSoE2Bwaa9RPdxZft19MgQ2dXDbHmBYpUM5CsSVNX+bBtEHfIH22hrG1m4PhB
         Gmf2xAB66GyNGzUUpd9Ij2idiH8zOGluof8ioFfrQgGCyiRw6Et5NUHcpniibS04yprC
         SpOSndqHluRP0uNnjsN7+rg1RALAOlPDE7Ma5eIeYiOw6mNRk8yVScq5QybFzVn4NdKl
         orDtaKarSctFzGJTx2tAkAb7O8GuXJ3068FEQ4d8l45g6xZba+WOu47hRKaHpg/wDppE
         AkJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672120; x=1797276920;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mClII07PExfyTjTo8sz/non2cv5mL0MBahmuvdPQm0M=;
        b=OiPKNibFbfpL6NzWOewdB+BnyK4C4OH7cwPF0dfdlvFfykAFJzGC3nFUq7k1WLUUOC
         VxPfqcLHWyFSybByybDCqTYu8a6DKHidlxHCWH7rrWZ9nN+RTCbCohoKWWrGOse3FXhM
         HwaCNvo22WYDPo4kIwSzQiXxM6+dIViIsiKAko3khJUi3uS+iPcYtJqHevdxbTbTHmvh
         PbSyWBCXDA9cLQAj9F50kB3lTnGEaKYzVAAay1kK5ZyH8DcusSHzVxyhV8IDslI7sXNZ
         cPBObMJd37MGH1f/RtLzpGMIHZ/vQuutjekJdDUi7O565jWaSZv5z5psUqQyP9VcORPq
         v2Iw==
X-Forwarded-Encrypted: i=1; AL+hErERGweANVh2Bi2NjJhQP57HVfoi7gzpnCMhKJnnQG1XHDD0GXjGzOv04MrD1uuBP465CW9JbLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBlttq7v0F6wh8socFR1fTh7CnBobCKdT+jw91O5NAi5j6T6Cl
	rLalCV8Gpv681MjF+mDo1VbYVLcXknkDlypdGkERtHrlqzlgIpKtQCEg
X-Gm-Gg: AZFdTZdli5ziOxQo/8fVgvKW1qEgzU7FeM7GC+DncMfzI44ILqLR4GXHMaXOrk5Plro
	tPOE0ZNDzn1r1n+QH7uQ6hd46jdxNrjLSLJc/uFIia2sxD7tBBrtdQY2fv4mJr+zKxekkbj4J7b
	M0Q7lX5q7ij7qG9PFHxjz2Vff2KR77Hg8eC5Wjv0dw/MZ+OE3nh0rf/DJDAK48J20e9MFXZ2vXU
	9ABe0cuGDxppsyvDeGemapxUEy0g+aj4ST7a3Dp1uwvyotJcn6k0UDCyOK5VMP/LNZ5X3gpMick
	w/2jwctaQqifxVJ5uBqim0u0ePihEAvuzdHS1/EFv9N9UAoNFmRcGHc5xx80UnfYkvMK0UJ/XDI
	UW9mRwAMiz7C9SdAzKHU/3NPX2IjyuKuqwiHZmz3xF/0+VLctyTRnWyRLp3dHgFLKkIft7Iekg+
	Bd4wTTwZ+IkuX74V21qztsASDG+nsWzI8qYKxCSCuQZOIecb2MokQ6LIu0/xtmr6Dyc752MTJdj
	g7MAH4CVzq58XjIHEAoKzZlH/qtbCTCctMXvOYiqXkdyLH6w+JFl8mdYiXfE9oHwDBslW8fNZzm
	KuFqoDTesl3x3/z3J34ePxFlI3IE25ECRwH/HYZTRI29TvQ6TT9ZhIH7Og7Uv0ltl/ymiWxuHy3
	D5XfuwuLCdlSZfldtLjFCBXp9dxUCqSDUzb6e
X-Received: by 2002:a05:6102:4412:b0:7c1:5862:a97c with SMTP id ada2fe7eead31-7daec9085e0mr10179864137.37.1796672120221;
        Mon, 07 Dec 2026 11:35:20 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1038057cesm288982241.5.2026.12.07.11.35.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:35:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 11:35:07 -0800
Message-Id: <DNER3VMWJC47.2DQKI601HV96@gmail.com>
Cc: "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>, "Linux Next
 Mailing List" <linux-next@vger.kernel.org>, "Mark Severson"
 <gr3yf0x87@skyn3tlab.com>, "Yonghong Song" <yonghong.song@linux.dev>
Subject: Re: linux-next: manual merge of the bpf-next tree with the jc_docs
 tree
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jonathan Corbet" <corbet@lwn.net>, "Mark Brown" <broonie@kernel.org>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "bpf" <bpf@vger.kernel.org>, "Networking"
 <netdev@vger.kernel.org>
In-Reply-To: <878q203nzl.fsf@trenco.lwn.net>
References: <awhFZdaQIUEMbV9W@sirena.org.uk> <878q203nzl.fsf@trenco.lwn.net>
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

On Mon, Dec 7, 2026 at 11:11 AM Jonathan Corbet <corbet@lwn.net> wrote:
>
> So I pondered on this for some time, trying to figure out what was going
> on here.  In the end, I reverted edb9f53371e4a, so that Linus only
> receives one opinion on what the minimum version should actually be.

1.24 is the right minimum. Thanks.
