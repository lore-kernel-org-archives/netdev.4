Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814204;
	b=k3P19wUmw2HMn/0M7ZuiXMMEEZj7nsEB5chhcr2jaZsLlPDiTgPcvUGRLVBlEI4TVvU6
	 6ulNQ7CBfvalk05k0Si+0tIlgcbCZoaH8icKzk89sKmnusXpHSzy2J3ftqAL35mdNa0Mq
	 +voAztMJG5Sa+4q7QVj+LyXGEDlepTwopX99jBy+9Jh5Ah+lsRO+aZOZ0pqbUbEbo9H1V
	 QDUBwLr2nFXw6onG803V8SWrgf8Qsli8oS703ebk4wDyeVQQopSPMUkUqVWtqZeRKe6Ba
	 jncNTB5YLyQSb4ed+yEGe3Et6wu3MnANW5pZefu+YeN5NBOt+XQpZngUeZgrHJTDRRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kkve26vELYKsxOf0v7jva/1G8AgnnNI+VFVXAB+cFIA=;
	b=KGO35rVYsN9IW/KvYBZe5sRfgjzwF0ojOkEUnW0ANRNeqoO4eGafnvB9Cmi7+4aFmq2I
	 HXhSywXk727R38L4VYzOAeThg3z/byYqzG60/rNi//ikdqtt3UxP+zNOSrFnWYZEr722r
	 qBeONJVi5sBbbX/tqCkMzJRjXkqhE3wXfM1wkwEiDLx3ngcxcdI+WzemV5MqkNw0CsVQi
	 ISZnu/MCZX7nLgAyOH3bBYu/puJGtCnK8DJYsXDNI/KgEDNvjIIIia81IEw3Ll9HGvSQh
	 kbXD3PlHUnsBgKlBkzluHC29KTa6OJ80tbXVtdlqvEkPz33DAxQauopzd5nLMm6e1qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZheD6Ws;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F330606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F330606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZheD6Ws
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so5727925e9.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 03:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814203; x=1797419003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kkve26vELYKsxOf0v7jva/1G8AgnnNI+VFVXAB+cFIA=;
        b=MZheD6Wsoy+mK9YNSJ6HL7qlKbpwpRP8GR+HCukD0X3AXthmAwjW3L8WLH46ORX/nP
         fN0ohLr5QGCJpss0g2VKz7Q+623wuj6nDNwJq+p7DOCDyB5Rzogj3ldGsqeVj9OMm1D4
         bwoAJe5c430KTrcgSefOvcXx1deU48x3lEqeNKjy9alq/DSQNOtGPeAXZGqMoLFDG06K
         L68KZcXsy7m5D8NLclzsfvPxJAL2brQKXcOeB/Z0iAfxyrwaGGPOjV6VPuppeEb79xv/
         KEwQNMxeRDcFjskwLlNlwrFj16xwW4gl8KgPBXAbFQrXXFRrpI7iFX/unCKLCFllicbi
         moUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814203; x=1797419003;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkve26vELYKsxOf0v7jva/1G8AgnnNI+VFVXAB+cFIA=;
        b=MJg6XwbqoszGy6VQuZEEN9wpW9SrrLClsBiHmYH9MeArvTCKkZJxeT6uwC6ekqAD1V
         aPmvUjPHtkLqlmXMgnkRZUHxnJ/TWxMw3fPlk3pla3MNp31WFj+kky+6ekJwE6+XIK27
         IpPoML2YMLpx55jpEmZcvZKG6+o5zLl49VFzncyJbd79clqL8Z6U/8xBqZcNfT9baZal
         Qf0YyF6xEYQ7bkndajepzMi6WmAEQwNCsyEkCm/3BCMnLMpAEhClTgjZSTi8WZ72Q4v2
         NEtiVQbFhHLKGhAhiUs1Oh7sIKf4jSxi3zow9FP+dPqZHVtfp+Ph4rw2rVWVv9jcrVxR
         GrEQ==
X-Gm-Message-State: APuU4Z/PG1LvbBiSefybsyfjujOgp1yNMjBy60jtGlZAgSiSf7A77J4F
	vWLlZ1+0QOmu9Bgh6NBOpULFDmnUA7+NMU+psLu3AX9bBzKTk2y5jwc7
X-Gm-Gg: AZFdTZcxWgR4jhsNpd3128nEqJ4d2sxSZjCyRlXGmYvI8WuodDszhIgC+fGTJb4hK4z
	X2N1tagzs7r5QahXOO4hQKLRS0f1JAtU7Q0jBzbHa9a0a0gAI9Sppsg+qn/pFrP5iqljHwqPc8A
	oeRrq/UfDcAn40nJjg/AwcKU3ojlzdH3fP+eEgpoi+/NCdD51IronlwIeMWIPy3wm8XAYpOm8Hu
	JMlQRDS6um0qK/6m3d5Yo9AU5oJEPXxNED+IAmQDLG+PTx6DwEE6flgBtwMM5M8fDP1b8ZjHeXA
	EIwzou+FxLBXc7A9Y1VSs2ITI39UL83mWcgl+bjpyhTzbRtS4jBLj8Q4kYhTGVpUIOz18f7wmZW
	3jiJAT8Fq9jlXKoLNLeqGHOK6WhyyX3ExTEh4fbrv5ew/h/CjxXUrm6gN9Iz+7ZR1T5y1NTLQGG
	QqslTul7N/9BwBy5PVpUjdyO0mJ0bAxg26vZvTC5/H+t/iFx7HJsn0VLDkWU/FGUmgG5yhU9EMr
	QvEZsfpi1Rd0rhfztSSMTfwmz3UaqT6LENzgjcp8iUQzHbIrqzPtOXeCG5GXAt8/WLrdUBiAmgZ
	zNDP+lrgNRo6Pz3nFZ+esjiy/ThlFOoT8V1s3Z/J1Gz7f1TOGLLjWcsmrAUPyJsc
X-Received: by 2002:a05:600c:4f0c:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bc0ed14ab0mr53938515e9.11.1796814202471;
        Wed, 09 Dec 2026 03:03:22 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1768ddsm31660955e9.3.2026.12.09.03.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:03:22 -0800 (PST)
Date: Wed, 9 Dec 2026 11:03:20 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org,
 akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 j.koeppeler@tu-berlin.de, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH net-next v8 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Message-ID: <20261209110320.09c32dce@pumpkin>
In-Reply-To: <20261208190531.72492-5-simon.schippers@tu-dortmund.de>
References: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
	<20261208190531.72492-5-simon.schippers@tu-dortmund.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 20:05:31 +0100
Simon Schippers <simon.schippers@tu-dortmund.de> wrote:

> Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
> ptr_ring to reduce TX drops") a qdisc on veth gets backpressure, but only
> once the 256-entry ptr_ring is full. Until then the ring is a dark buffer
> in front of the qdisc. Add BQL so the qdisc gets feedback much earlier.
> 
> BQL charges one unit per packet instead of skb->len, as veth takes about
> the same time per packet regardless of its size. On veth, the limit,
> limit_min, limit_max and inflight files in byte_queue_limits therefore
> count packets.

Why is that any different from making the 256 entry ring smaller?

Isn't it also likely that the packets will end up on a physical network?
In which case it probably makes sense to count the bytes.

If the BQL limit is configurable, then counting bytes would make it
have a similar range to other interfaces.

David
