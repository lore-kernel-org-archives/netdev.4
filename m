Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894296;
	b=hoFjz54cHBk/73nd8Fs311jWGoJLaFGkSWdylIHwX1GnNXs+OW5yNqOY8E+OeJSVSeet
	 w+4MYYCwxDAHnWbCRX6L3AKfB5KSxb0ls3cdkqrYMCpijAwnetNAXNJGz8solBFBfn1vQ
	 LkPdYMLj8Xwvk5Au/fY9SBXSzu8Cmdi0GZfb0sqLZA9CwmGe2P/qxw6PujH+hmyh/jc9Q
	 ggOy1ccp+LVvtI78ur9g73H2Gl9YHSYGzrVQXj8IbF+r++VFE8jNbJffg8YCMvb3Y3WPt
	 hLJKQOZZRiEdZeaX+5RebiIEqgxW2+R7JByQDMuBMUlPoQfpOqjRlpA43YJF4DZ8ykg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
	b=cx+8VHEWVKyBC5Gk4mcROYbNB+mzWhPqPMuBYc4sumARTwsICRUyUlh32COuAmPS09de
	 dWnckuzpXHZvbWbwdO4/20fFa71iYarIEQF2QVETmnYDjASbc2N7irBS3A62q46R3wCQ9
	 WlJkRuWR3zaAmLeyeAPIF8nL2RuRLuTdj3mXQoqQpX1JrIOIlcFLn6dYlPgPs9V9GFGGy
	 kjaMdg6lV1R3dX++XKS3Pf7qkUJMiQriYrRrnKWu3Zq5lQiEOm5M0nqNF7tlmLzzDfgJp
	 Rsx/GoXdREkjfOU2OW0Wg2o3kG4Fc7SlG67lsWWBzc7mOb9pc7BlSNKQMz3nYzOsWBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3Q61XY4;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF0F606A330
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF0F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3Q61XY4
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so12852995e9.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894294; x=1797499094; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
        b=N3Q61XY4bvZRFM2ZI4n+ywa0CPbu5UuJ7KXdQvGacP9od/qu4hUXRbMkuSDtWBDyNX
         YS8W2WfFoysnG0NGcF1metOsbbuvuv8SqxBgMABzqqSWpcLvqJn36xZR9p37plSv1t9f
         qnMxrlrlgoEyIXb9VzQ7PUT93trfgnpDie1ADYdXdOwVsoWySgndHGQzye3nr1OfJmKI
         l9dwXehxUtgEG2oR4gc1/Zj3Ug6L0Uz+HAprxHN+kRCql0nX+Ec9DYU6RnCNHpPRiix9
         jsYDDAksvVmUxooz/iRxdQdG/MotLcGVuj19vAh/GhQJvTgyZktVt/wGR0UPYES+pQA3
         UI+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894294; x=1797499094;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
        b=Ti6peA5IIOxgNVq1MYz6b7Dkjb9wcDmb0Ohwfg9bH5gLTs+RVuf6QKB1F1p9+1H1bJ
         HZ20kizmCEJ9EeM0tB4i6yLodWTEH8dzkg5QUZ83D6w0HiAoQnlLIDO1yNO5Ej48Iql+
         dgV4bxkLMomzUgySmRJwwC5tmbP86G09BOyYes+uaBPDRKZAZcCWasBD2FayvxsloPCP
         65iYBBWPBeUCXP7E9hGj/AGy06gBlENF9KYegrF6gPVE6VtrlsaG+VyDbdATJ9N1TRRB
         7pUBNMP2+WRKKqeKj6moWDtehPd9R8C70CyHhCxcPu/XcWbwETkSLiUm1aGQj+jZk7Do
         biLA==
X-Forwarded-Encrypted: i=1; AL+hErFufK47kS+4Fa6NDYtTidZc4pZtrkJAooraP0wsiYMPIFUlP2PwfxGE8zQ8AL0qmiGxZgQxmAw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eWLnUeFENio9395GHWkhWXLF1Jf+dQ5Wt/7vR2HNLtw5tjVrl
	nApd21xME72PzTSZm08bfN7GZST4xxPYDHanr78q6mq7ks2gFlt6uB8i
X-Gm-Gg: AZFdTZep2GQyzGftdr3KCCQwZLcKb4MTHOoXpTssVKWYAhlTSLaeAmw+3EZbOJ6DFGK
	rfAWaJWIsIiQgynhIvEEUoCyURRj1k6wiYDOd+J3I9GT7rfR/ai/vD5fg+zoESLzGBKZM2m4MdV
	yQSYajff+d1fiamrTyluGgfCPQ2N32X6YMVRpcuSw07+Toduke4pWMYMs84gRz30Y7o+7qr+2/c
	RJ2eXUpuYlr43NCjgJAi0/rY/IdrshRl7r3scKNvqk4xfmVYC8tsoXMDrRC625gtZkVRItjlrLN
	jviZAhFrM5UvLi/dsp+v2epxPGYXVtklH72GMw1OSIVjO3t+ZuD/hehl55WXgibdkp/bMtQfRjp
	WmWE5iiKrNPfl6EsQM/UDUbYEDo0/kwADwFTqkJucDmOjhZB6J9rxQJvOzo2Fx13PfAqJdOLyIp
	8xU/K/w0PXgtR9tQNIs+ljQomIlqakMBrxWplCAGRSBNAPSJXUe4/dEz0gVoNSHIllMd4bQGgcN
	mqXiAI/WRS3QeIqXyt18zDE18D0YFG/f1wzApeJpl6EOTjxWzFRUomaw9DZruVd1w8dybFVm6ZI
	/RiVO0PIE0CMG+Hx99MiHg0FhYUrtNo1maklZV/N8jVd4nd00AhieWckrBc3wlf3og==
X-Received: by 2002:a05:600c:3b18:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bc0ed2ed9bmr108066385e9.21.1796894294165;
        Thu, 10 Dec 2026 01:18:14 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm19173215e9.3.2026.12.10.01.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:18:13 -0800 (PST)
Date: Thu, 10 Dec 2026 09:18:12 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
Subject: Re: [PATCH 3/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <20261210091812.3323044b@pumpkin>
In-Reply-To: <20261208222408.67218-4-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-4-usama.arif@linux.dev>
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

On Tue,  8 Dec 2026 14:23:34 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
> 64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
> init_on_alloc, all of it gets zeroed.

The sysfs code may well zero it as well.

>  Most seq files are far smaller:
> on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
> closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
> status and cgroup files, yet nearly all of them had a 64K buffer.
> 
> Start with 4K, as kernels with 4K pages already do.  sysfs still gets
> PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
> A record that doesn't fit grows the buffer by doubling, running ->show()
> again for each step, and a read() of a multi-record file returns about
> 4K at a time.  Both already happen with 4K pages, where nothing changes.

I don't think you can change that copy of PAGE_SIZE unless you also change
all of the other places that PAGE_SIZE is used in association with the
sysfs_code.
ISTR that sysfs_emit() relies on the same allocated buffer.
So the PAGE_SIZE all need changing to (say) SYSFS_BUF_SZ before the value
can be changed.

Even after changing all the snprintf() to sysfs_emit() there are a small
number of files in drivers that need extra changes.

David

> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  fs/seq_file.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/seq_file.c b/fs/seq_file.c
> index f4acbb8f9f2d35..d3fd283fc43043 100644
> --- a/fs/seq_file.c
> +++ b/fs/seq_file.c
> @@ -18,6 +18,7 @@
>  #include <linux/cred.h>
>  #include <linux/mm.h>
>  #include <linux/printk.h>
> +#include <linux/sizes.h>
>  #include <linux/string_helpers.h>
>  #include <linux/uio.h>
>  
> @@ -42,7 +43,7 @@ static void *seq_buf_alloc(unsigned long size)
>  static char *seq_alloc_first_buf(struct seq_file *m)
>  {
>  	if (!m->size)
> -		m->size = PAGE_SIZE;
> +		m->size = SZ_4K;
>  	m->buf = seq_buf_alloc(m->size);
>  	return m->buf;
>  }

