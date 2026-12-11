Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023683;
	b=yU+Vv4FVQLamfK/G868dlTLehc7v+j4zdPOlVBmeaKgYt66W8FuZZcgRmcoP9UeYLzKR
	 ZAmuPw4sQi2C4cF/1KPbhBcGB3TTUuO5tHQrXFSCGk2Li+LEYFAKeivqb1MIv3xL1ycHd
	 lm5ZiJd8yQcgLRtGOs5qcAZx9Xt5UC7H2oXBGxwq+hjJSUMNAfXdxK9Z1m13qvz/37UM3
	 UKwhEbJXTzXrHs+QG658pIizK8Sr1ULCxsgU5lmi/nN6o/Vm86/9JvVPIxVZw2KEG7JA9
	 eOdP5Mreo9Vhp1YXmFkvFSR7I904qhmnRwLnQ88WX1WKE2LlIuRKtsW6HQHbZc3LO/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=xkqaMtGN4KmVtWuN9Udyu4znFiF1moLcp6UdffeoYk0=;
	b=Krkq296Uk/o1vVP1892/NP3JVaIyzGRn/+PfMhjpJbGo+QtqoPqMZuR0vQUjxWTxilUg
	 05U1H8tqiQYk1gcLgAvFsiNfcIb+kazEM3tLGbSJFfYPHSkrU+VyK/l3D9rZarcSsHCXL
	 Davj0IQddDXaPHp8SK9E9KY5hu1HSMy02jjxe/QzgemiHdDqNfnhZRp/jKPLEHXa4euui
	 lkGuQVR3OSI7dDW5T9nyiBUov26TizeN8d7Gj+6cP8E4C583JDgNtFmlZQn30pXJGhDWx
	 GJ/9B2WCM4CXPMM19MZG5I5jCogskBzTPMxh0KlKPxqOXpASYSRfgX1PJ7hmPUsGkdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sFKwsgpk;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC79606A32F
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC79606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sFKwsgpk
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-99e156fe905so766827241.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023682; x=1797628482; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xkqaMtGN4KmVtWuN9Udyu4znFiF1moLcp6UdffeoYk0=;
        b=sFKwsgpk0kK9nLXKn+agzob31/qN/9LepKlad4iDEFg6bBnWeTrQ5pP8D80XHhYhMs
         Mnu1oz6W1iexNy7Hr27NuWMhRjYCrtKt7s5XyoxBLcjep3rs4OWoCMC6Pv8JRsdjNlCI
         kWo/rmgE6PrmZDtNRP4//DchojoZe7IfW0qQ/Zfu/IxcXlw4UVuYJ11/+n5cE6zwsHKV
         gDzi4aU4aN2jbaT+hTgsRcssJ4P1SmPWtEdWdmZazA2FCXtF2bezNePJpKMFv570PP33
         5O4jMFGjOihLZ8btE90G7EONYc5TRknuZKe15TP6tEEdkSxObcMhQA1U6B/1lGaKZ2Ci
         J80g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023682; x=1797628482;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkqaMtGN4KmVtWuN9Udyu4znFiF1moLcp6UdffeoYk0=;
        b=LbAHk6p7j1XEO/N5uMgfkuyVQgWymohafeIh7j0hWTxq4sXhIk25Vsr5jv1VYdUyqs
         5LsRnfyxV2sYcznunanyqCp1KgZ7WWhWi0fLRG0RG2UnmvgsbT5ImVzjzF83S1YccAIJ
         evToP3Q7D5RAg1Qh4cbUE63gVnYVFcW3cqkVrIaw4fIpO/zViLAmfoGe/MmNchUQd48U
         Weknqj1XtBQySIcGAPsAF6PzEf4+ORkn/Hzh1Gj9E60PJ0Ysm+d5YN9Ry8c1gNk5e1yT
         ZeUcyYnzquLDTxxD5y91p3mn+8a/kOl5NuL3oR7ismiJMmbzw0jcw3zXirofNStThdII
         m94g==
X-Forwarded-Encrypted: i=1; AL+hErGLnl0HpA8m9rvs+OtxBY/lCc+yq/vr0XNLj3NIW/WBFoTNx+nyhwqLoBU7L3s8sMDdjM+LAUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQOP4PXP7wd0eC72d1nKoSOXnS7VnDEyJaPEBCWn3fACPSIuCF
	/7U80XGuBZ2iMk5BRoHtxxeWkQfLZ9bALPdoYRk8iegkw3QeFndvWU/n
X-Gm-Gg: AZFdTZc+eMRk6Ge6VDLlOQMdnQlemC2z9ByG1mAOmwhCKSswjI4EVo1Rp3fFGrox/yF
	sJ/K8l2Wjd6vJ56KhJ7sVbw6OEnyn1AUd7C7ymv9NPUiZVz28rhCIIHPpCTabQJXCc6z0Kv0PUW
	jrxj81gPpyJSCap1Em+/jVhDeHd9mQ/3N2NYPmLvM+MCCZd9WTuR9nu86I2dZJknF3MaQRM8eb7
	F501pGFQZ6xPVMPZiRziSGm8uJ499v5n5TiDt/Kll1Jz6MS0VHmBXpHUZ2tHstAuRwWNVetEmlc
	e3HODiVLVbnFhYJtv0/rDx8XURGUS1pUoO3s7VQ5g96yMb6pwDb5HYviEjudkG4XLlsY/Vkqat7
	gPkzmF+IxTrE9au8zmbYK2DtxEG4t2XfQZOFFSR5xkUolhgH65AJHFoDYYOrWm71r0GkE22RQnU
	eF6JM0IDxMbspSkRr5GeRSGfshtH2ahZrbHyfLfrK16ft3NC5rkRHYGiZVCcM11djbRMkYKgSC+
	vFg5dLd682zXilmeCQ57NoFG/8pwMjRdPvyABlU/mxrVD++04WqWMp5uZntUSt1GKpsXwTZGH2V
	TKulq5BUbpGZAdIKQcws3Z7r9vrN4rZiQyvyxwLULmiXcMvzSUodBE/66cXmhVr/XW4hjth8+Ir
	0WPfiDa0JrYRALCls8Q9aFQxTMpO8sqGkuCVKhNZ7ka0h5IbudWvKM0U=
X-Received: by 2002:a05:6102:41ab:b0:7db:28b7:b059 with SMTP id ada2fe7eead31-7db8705d98amr147378137.10.1797023682165;
        Fri, 11 Dec 2026 13:14:42 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2f23b1sm1248953241.10.2026.12.11.13.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:14:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 13:14:39 -0800
Message-Id: <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next 02/15] net: track XDP activity through the
 installed program
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
In-Reply-To: <20261211123044.4037985-3-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org> <20261211123044.4037985-3-razor@blackwall.org>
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

On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> A later patch installs a wrapper program in the driver or in
> dev->xdp_prog, while the legacy program stays in dev->xdp_state. Use

This conflicts with Jakub's
commit f564749b3b26 ("net: record XDP programs propagated to lower devices")
in net-next. There netif_xdp_propagate() does this for a bond slave:

  dev_xdp_set_prog(dev, XDP_MODE_DRV, bpf->prog);

So the wrapper of the bond becomes the legacy prog of the slave.
The query in patch 10 will report it with prog ID 0.

Also dev_xdp_attach() in net-next refuses generic XDP on non-Ethernet
devices.
