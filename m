Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006172;
	b=jgfQMSRDvM6W8SyzObD2bPNRyWCs/UT78d/LRN6krGxwxIOBO5tAwM9Z5blb7gmYusMf
	 Klmc0ukNPYsBOexu1heATgvXsqhYb4jnkJeClQexhY7+yYyj6m17nXc2mjXftzxPT7Ixc
	 Gqk3fH6ETAjjKSi4dl56SjYLiKzhr/dJm9yvyTYVPr512lW2fZoaAHkBV9VKFmnIPr60E
	 T3OVu95SLlFO+ghU/0/5foCsxYOyD1VPGbAMCIju2qYzXXKJuTzeldUqyCQELN0PkUVck
	 lv8pqw7Xf+cxhjjz+sk6UOMXY0nEIaQPce1S0PWJdacNwIsS4yai5v5ihM6b3P7J2lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=28AcI1JmX2TdX2obbvZJN+2hN/bRKumaMKifoMYBYVM=;
	b=HvyDJuzfY8gACEVEcGU2zfHQJuIMbOqCWr3JpTe8++l9VdJ5yftes20FMd+/SiTnwjjD
	 YQCj6bgftXbDqvzOn34otvzRZMyu6Tm5KHIx8UrDzyzPqM7nBWG/bcC/kRFJsEx5/t8dR
	 NFATvpv93hFLgPM+sEK+MfIb14rUtP/0BkGDzB17uNwMboDZjaZCO9NJbqOTJEwGZ08Bp
	 gFvxQpoYRX1vfgVW2wXMXwJn8nvak8Y1gqjMbdMlbIUDyCErdVQO+IQMyNklF3py+kdvZ
	 2sC49R4QDZx6E+tQfs3Caxsju5PaGClZesGqt+xlHAYHZQo8cb35uQmIXeyic7C7xyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KNeNScbO;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA321606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA321606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KNeNScbO
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso1236281a12.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797006170; x=1797610970; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=28AcI1JmX2TdX2obbvZJN+2hN/bRKumaMKifoMYBYVM=;
        b=KNeNScbOXf7s51glcelGujHRFC+46TjX4WYePgREPRvsEz4LNAm0Kwq5pgi0ApkLra
         /bWgd/N/S4EgakvMT3IKfByEaaVDLcIheD9fr6/S0RlYYtcKRyMaUpxTVDsVoCy1zqZ/
         CHIiGjgF2G8UvMkP4bJqOqNRDucsvjBL/NrKKp/rLnArewNdwcvspgtfzVP7uBsEwZCp
         f9yrEsEXI38Shpz1oieOskOh4jw5kEmXOJW5krLx7ZNR3mHM2jev98yAbTPZkkBk0EyW
         Kf8gjenntCZlXeumLb7xl8DWlYEl3OsPHQUNz5E0GNTOFJxyaB/mxrcMS6DeoHnvrT2h
         3rCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006170; x=1797610970;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=28AcI1JmX2TdX2obbvZJN+2hN/bRKumaMKifoMYBYVM=;
        b=UHGjtOEJaPgED+9wQQz+JNxvHAJEbeD9X7UmGM+1zgfnVXpN4osl1HrZpXaB3QDbgr
         kfCOM3/rZoxjt7mlIBilk0ypRjaQUwBj3ZzCuKq6BQZlkDcdBVKc1lvsnEX2HygKz2Uq
         mRR9EtWTikQORtUwHWdkRrRBqqBRkCUiipV5oM0/j7q+rEDMuvkGc2qTL8UcZ0NMANt4
         bpWD5B+b2aDk+58rCScjV75Z6NgvDkHlqvji4L0RshOvc3+czIvtEXYmBjovlde9kFPe
         gyRL6F9c6VsQjpRb9IPlGlfHlnT/r1VV2Fo4c3BV8nuBIrAdn19Xg9YX4alt5DW9NmT/
         5ROA==
X-Forwarded-Encrypted: i=1; AL+hErG5wgMo/w7DK+ptMm1AwerDAXGWi4TP1gTFRNHMsLn35vsyl56P/qXG63wwLiyQ6T8XL2OoJ2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH30bwrDR0DkgiwJd9li9P3TOcmIyUoT3K7NEpq6k+TNKUshjui
	HwV3bZzxwOnf/2+eqS5gq9n8eA6UQa0QX9K/L9JqJYtvQA5C+iWKDE1vJRjWUrHX9DU=
X-Gm-Gg: AZFdTZcr65eG/l5AmdDQVU4V97dTo/NFyNDHybvQ9+cWjIbu+AylQWYxgjOoMrtJTbj
	R10BdpFHtGxdQgymgxf0noRExqBmBu2I84IsoDyd7ud4tw9iNSaCONutDYH/VelzAXt5j+xUI9x
	kJ4OzDotqTltJ8vp6uUAkzutOeat/p3Tirza0RmlcS/VGfnDM3PdPyOhaRsw0vhWkgomlriK4/k
	0Pzz/nt9dR4urEYGfCfqGJl7xE4HDFwOpB3L6BnLIn2qYZknjNxSzsPmGDV3cQMYROMTzVUaRFW
	RzmO3Y2/AVq2TILEZrURKKWBB+5PKN5yazF5wSPkvtul0tG5H95i9RPviYp37zOQDW7vphBiVsD
	eickRPVqrwupn9B0sKf4Gs7eeymdUYDMGdBr5S5x8Evma4nVxikJOeekQIhoXfET4/AMWfUvJw7
	opU2oxc0Hp7DPzLTvOybAp/cYuz5vz/GHcN9xGtZSEXNI9EUI8lfLLUqalOTamUbxBDEFLDEobT
	EXUs2Ud4f6hj3vhlfyoU5HqpU4lDEI2dJcRIE2AzKairvvsGdC71kDvi1j06mjudWFe6+V3QMuA
	6jBghp0DrQi4EtoEa3Vn
X-Received: by 2002:a05:6402:a50e:b0:6bb:d5d7:8c50 with SMTP id 4fb4d7f45d1cf-6c16b16dd36mr1542981a12.7.1797006170233;
        Fri, 11 Dec 2026 08:22:50 -0800 (PST)
Received: from cloudflare.com ([2a09:bac6:5067:2432::39b:6d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16094371bsm856712a12.23.2026.12.11.08.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:22:48 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
Cc: "Jiayuan Chen" <jiayuan.chen@linux.dev>,  <bpf@vger.kernel.org>,  "David
 S. Miller" <davem@davemloft.net>,  "Eric Dumazet" <edumazet@kernel.org>,
  "Jakub Kicinski" <kuba@kernel.org>,  "Paolo Abeni" <pabeni@redhat.com>,
  "Willem de Bruijn" <willemb@google.com>,  "Simon Horman"
 <horms@kernel.org>,  "Daniel Borkmann" <daniel@iogearbox.net>,  "Andrii
 Nakryiko" <andrii@kernel.org>,  "Eduard Zingerman" <eddyz87@gmail.com>,
  "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,  "Martin KaFai Lau"
 <martin.lau@linux.dev>,  "Song Liu" <song@kernel.org>,  "Yonghong Song"
 <yonghong.song@linux.dev>,  "Jiri Olsa" <jolsa@kernel.org>,  "Emil
 Tsalapatis" <emil@etsalapatis.com>,  "Ihor Solodrai"
 <ihor.solodrai@linux.dev>,  "Shuah Khan" <shuah@kernel.org>,  "Sechang
 Lim" <rhkrqnwk98@gmail.com>,  "Michal Luczaj" <mhal@rbox.co>,  "Mattia
 Meleleo" <mattia.meleleo@coralogix.com>,  "Kuniyuki Iwashima"
 <kuniyu@google.com>,  <linux-kernel@vger.kernel.org>,
  <netdev@vger.kernel.org>,  <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
In-Reply-To: <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com> (Alexei Starovoitov's
	message of "Thu, 10 Dec 2026 12:37:11 -0800")
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
	<DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com>
User-Agent: mu4e 1.14.1; emacs 30.2
Date: Fri, 11 Dec 2026 17:22:47 +0100
Message-ID: <87fqw3vlbc.fsf@cloudflare.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 10, 2026 at 12:37 PM -08, Alexei Starovoitov wrote:
> I think the maps have to stay. sk_lookup progs have no other way to pick
> a socket for bpf_sk_assign().

sk_lookup users also have the option of reuseport_sockarray, but there
are a couple feature gaps:

1. reuseport_sockarray doesn't allow single socket to be linked to more
than one sockarray at a time,
2. there's not hashmap variant.
