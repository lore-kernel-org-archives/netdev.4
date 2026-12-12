Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042247;
	b=abLc/OxA1IT5+Jkj0W4dokb5+oTITBYHNnBL/XnSA2jQpT/gFSgYH45HsAKx/a0JVFMi
	 0h9LCDS5EBrG2nkJvpMKXLWtk6++RKbZrGIyE0X3iRiuU0+WkwlGDKXG3fIc60a44Aws8
	 pzqJYj1t7OIbrmIZvNEotzFiw9c05xOd+HwMGZtRnah1QpBeBngBc8Dp12o5vFsv04bRN
	 JF6n3BEXuTK69LzUVMAaNEUmfFsJidblzPgeOHcpdoy/dD6z6lrNPtUAnG76cqQ76uaj9
	 Jj5P5QvGQeBX7Zl2gOQesHC/CAJU3a/Nm8Pj0kpM6tY0PYMZyQaYFt7SrWNYjwc7+rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=SRpvkFJMUOGs1I5Uc1YqeDRvrc1HdQrcm7bOvXBJ9sc=;
	b=Jlloujkt6hDGgC7zqtf6cOCbBKf8My/Zyo2yhrRPvtE8u1X15qZhzvndCjJGNN5ltEpu
	 VkB+Q3QfgNQJL7Jc4omvaMbQVxDgUdybQPT3A0I7arl90N5Pe1jLEdNZquZjduWxuaslo
	 0Vnd9ahgi1UpgbSqgilr9CLtB9grluDa9itCuWqV9IAhFt7wG/+cZYy6Q/tDVwbCIAn1k
	 fpVYGuYkvszA/0wvF5OWdp62oLOEeOa9j4CzKsY5F1hXoM4jcBPXZ72Uqn/9bHHNcI1MS
	 RSBo0IjlX7vYVTIJcBsx/PhsxxpPrdq327t7ci83fFKy6laFoSEj8CUfB9mshmoCR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p01MHbi3;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCEE606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBCEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p01MHbi3
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so956714a91.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797042246; x=1797647046; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SRpvkFJMUOGs1I5Uc1YqeDRvrc1HdQrcm7bOvXBJ9sc=;
        b=p01MHbi3Cx1JSDP2eEJtHKCZRo6T/zPGca6rIw10h9KtJ0fRUAWKQHxZFvT6wxNEn7
         muGwnQaxrCjKJ1n1QgHw7J7TOTrEnYtR95IxPejnIu86W3xcVT7QNO7WVF3z7+MeUWZU
         9Q8faZcvwn9+gocgvcJugFpfOGksKKgkpQSYSnXSkUIsMcgES9zW6NPsr+qv40XrjPe5
         SPHy7dYJpBIpITGHcazVkrePXpsbMBJjjNts1tKoKbgRvoMx7Mdc4p3+5tCeAI/QNac8
         3+PJ3gNDPALw0x49qNtdBTlEKw/8BEBOvefl+5WNoxGXGpXp3cXXwlHNr3v58uxnNLEr
         EwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042246; x=1797647046;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SRpvkFJMUOGs1I5Uc1YqeDRvrc1HdQrcm7bOvXBJ9sc=;
        b=1S7FPySefnLCqiBVrxCBbD9wdEbVWkD27CSURlrwFO0kklMllptiXMI3hhPq2kvsW7
         0w55VfPsMf0b2CuJqD0LDXpDg/73np5/j+ziDbTudCFQYGODeFPJAGuivpATro0ahtFy
         EKS8Ato2Kf5ssyo/prLE4YiAOsQogzCZwpYcxNEUdfR9AU6UuttXpjRXx0bGZWjzYcao
         X9h0h6yPZa8gYO1bdC3uipsTvqlqLKAy+itschc/3lsFcG7dEsMmcViTuXsli6Ed8EO0
         HRg11933QDn10UdNfNZFj/ioD8FF57miY6Pct3ZwZ99jOGJTJ0SXpqaoV0pz+F+LPc/w
         mmMQ==
X-Forwarded-Encrypted: i=1; AL+hErEKhBZnVV8gtNMCBJeziXHifii7zM01cRyxqLe2MmCfsir7R3TWVYOw7UWPiOPq/yM1Q5I7v7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEybeifJ3qxTGqG13zfc/2cHg33P+C9M8T0FJ2uu/Gp/rXn5ncf
	GSCVwlxNMfw+6dfpX0/uW4aQi03lcPeat4H+7Hvf9lugSLVEiZYEqJbz
X-Gm-Gg: AZFdTZcwqZUUwQLyCp14X9aIKNTsHZAfU2rtdurw/wuTUVuWcUgRzULpsEsip3d0bQH
	rz837R0ks0QYZIo1Wc3rWuGd+laAkYorL97Da6RXqipOWTadIpr9+vYmWNYvhQpCeTyPKQryguS
	mNMYIWM7yYjsehZc/E4SXcwxUa/WAp4TDTqsKsri367P7bUsfuwGShROYVgGq+PM4HST+mtOtB+
	uEYDD0HA46jCSfxKVN8mZ9RpZdgm2wYhEsS5w1IU4wyC81TNY6nDWIy1dQX8kL9Y9y74u90gCIB
	wEvXIH/Dx5YEgNss5RikwZ9Mvgib3t+FlAwEBZhlLF8kRthIhJAZS1i1dtKR3GBxwrSTpdZF94y
	adVmIEzGuuQMxOcc83WmISrlTUhyEJWZmEQtMAEA3IpTF60LSusQ4kMOWqWurjm6iPQWudSnmP8
	7tPZhJ7URgC2/iaJ73jcP+DaZcsrRDS3gn2yVy9UoK9sMYpUv1CiFh1pM7XA6fbqqcJsiwADrIg
	zb3rvGJT9KEOTpGsMQvPZU9jVh9jfyQW/t239dZryVlOpljQlNVuMWXUO6rHrdZWz3lwuCac1aa
	AYlGUDaAEQth4nMYuUAtgF6fjXjvwMCBqRLEArF6EPgbXxsKNXaVLNwTczIQzKdcyjUkewoyher
	R9dRUMBm6NC+cd1L5jM928+UaFBjv6KH68A==
X-Received: by 2002:a17:90b:1fd0:b0:3b8:7384:e2c9 with SMTP id 98e67ed59e1d1-3b8e071eb0cmr437974a91.54.1797042246178;
        Fri, 11 Dec 2026 18:24:06 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3f2333sm3861361a91.3.2026.12.11.18.24.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 18:24:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 02:24:05 +0000
Message-Id: <DNIEB6OZF3BR.10FIRPB11BCP2@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next 00/15] bpf, xdp: multi-program XDP attachment
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
In-Reply-To: <792a37f9-147c-4215-8b47-5b4480140304@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org> <DNI7XRXJC8DD.1YDP0NO26JNQQ@gmail.com> <792a37f9-147c-4215-8b47-5b4480140304@blackwall.org>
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

On Fri, Dec 11, 2026 at 02:58 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>    loop, members in dispatcher   9.0  13.4  22.1  31.1
>    v1 image                     10.8  14.3  21.8  29.6
>    image w/o redirect clear      9.0  10.9  15.2  19.0

Thanks for benchmarking it.
That's more or less what I expected.

> chain is freed when removing the wrapper fails. If you'd still rather
> start without the image, I can drop patches 4,5 and the snapshots and
> bring it back together with tcx/netkit.

Though it's faster I would start without the image,
only to avoid churn when it's adopted to run tcx/netkit later.
Then in one go one patch set will add image to xdp/tcx/netkit.
Does it make sense?

