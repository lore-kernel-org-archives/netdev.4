Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874661;
	b=3iYm45TaaTUlBcQfw11VOYJCgQFX4BXYpK8JtePouTl3/xylyFFa9o/lPlyVdn4h7sCW
	 FHek1Ok165d9OuTSIEiFVbq8TW+qVcJcnDIBvKEpqzYMIuO4+dZGmNBsYU/xMHMODEFFu
	 PydN1yK0yiJd7qXXORnchC5txr8EBp18Q+7nlQleH2JwWclD+M5JEI3cfzWGW64/w41y1
	 9f/07a2UD3jtcpAserUYQkd0HqgazTqx80jMMBCBk3oAmfzhtQQljPA5hGcVfbbBG1j2H
	 OTMFWrMbb/hDjGk68Qv/9yWaG5+afS5w7B1dc22HQU8ekGQQx2/3lSQpaJcZC7HcwMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RDB2He7zryhCspXCUBammUM82gMdmu/JcqDLAPunmVY=;
	b=T+/q86Vk8j5/BU+axYxMaUTMoal4ioEJXX7KFYPRl+LBbK9LeeH6BndZ0iB6WE3z0R+f
	 4wBfi3l8yTViQXrL2aqWtPI5fPAuSi1tut6y2l7XswxzWvhxXuh8O25XxQx+ClG2VERMX
	 i6eRH4au/sBC5VVe5R0jCWFheUCtKNp5oq9/0qnl/4aIgR1BpKxlcpJwTNXzDKcXFKPS4
	 5Jnj3l92F/0IE8KBpiPrTKXY+pUZR58VqvWP7n9ZOrNM6mdI39X8I7R02Q/fz/hXbdgzJ
	 kX/ii8yCRbAXNh1x6q2DaoyB9mTWnvlVRZ3M3SuVmPHPnqSx5+Bk5OfNR6W0bSlo+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W6A2LDBY;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A122606F661
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A122606F661
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W6A2LDBY
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f72cbf9d45so254175ad.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797874661; x=1798479461; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDB2He7zryhCspXCUBammUM82gMdmu/JcqDLAPunmVY=;
        b=W6A2LDBYWo5t6s7zcBLWOUCSVBnFtnVP3DBlx4j2B8nlkmrG/ymmR+s/on0WMzTB/a
         qqM799cmDECE6qpmSdXEhMHSmmnh68WSml0z5bs/EQkaXpzb6tPLMFl1LIbOnTHS/q+g
         W9m2Ufu+vjG+mRGT2at9fcCWaZYzQ9eFp+4KsdiX8P4gt8vRqR0Ih5fSycuh7kex+e3n
         JVKYhsiUKlAa6d0IlmqbGe1hjaJZSjAWID5CWpO18gyiP/URHDrBjby1Mnpi+CptbKmo
         9wsd+taAMR1lyyB+d61vrJQKCk1k9thJu4wv5Glp3Sh8p+hiTb5bluaCy6TZcuv6wWIy
         FbkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874661; x=1798479461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RDB2He7zryhCspXCUBammUM82gMdmu/JcqDLAPunmVY=;
        b=S+YxxpLYKziGOQBuRHUgHLlQihQ7Re6QVM/S5tCTeGX8EkUbuxzj+4CeglRJk0YaqP
         Ch8xRWYv+3HhXOL/uYIta0lfvHaBiupmbfe6c5N6y6OOrXFQ4mVf91jypMwFTz8vN0eT
         IJ79EMxVZisXV4i+H8wA2qmVLA0cQzTsLmDf2m3QrIvVDv25dMICvmAXYoe7ymGlfW4X
         sn1nIdF06hLtRXHlyi8KV7IXCAeyCh534AzpyqjlccTmUby+hSI2R17nGb87BFhkePTL
         aH0lD3eMKHKTkfc9ojgwpJx1e/LLcQFqxi8jpK0dSGB++dUz1AwtB9Fnmn/dtoVpGGKI
         2UgA==
X-Forwarded-Encrypted: i=1; AL+hErHGPHsCGyWEbW7PyJFiQviDEMEKBTyRDiEIAR4qZebTOu8GlbFTxhvzQeLJMifi/1H/HDcqjyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK8cS6aa6DEAtoV/ob5T2TDgIggZnNpd2ob+FNYGtlcEOX5DOb
	YVfzRqSe11JZnTsI/+p/jb6LDAeF/FX5cYPVjPpOOv11hhGN8H92MbqI6+xUSpzw1VU=
X-Gm-Gg: AZFdTZeon0lxPn0ECUFTyf0KN5/X4uJ5sgFklhEi0VZXgylhi8IkEhuBPkfXnH+3u12
	buJeL3wVWnEprpBK3Ud4yvRm/a1ZMCBDcdfi48DGQDGZ/t9eKQWpqu2B7SWlKVk5ykzBqDjLfCI
	KiXxR2rn3x3cQmB5uKI2Ouv1gmINWcMZwB5WRXTX4Jx4+xpldNdDhbiOwnyeYggveCOE+C7q5NL
	uaKOC2PqdMG8ezPzjUlQ9mgX6OR63aiD3W6BrGz7MygUSgWgIpKxWEmLIR5P668J2MaugS8BlRz
	Y4WN4K+NrAx0NFzZLI89i6DhazwY93ErmuDDoUCDNBbNSh+2WOaXdnvPbxlPMYiWjrx4Zhnv1aQ
	l7MkapnnOirccZ60gsIHIDIojt0n9dnwBunKYF79jGG6vXgxuCK14yLsuWELNkYIGrN74v4GwIQ
	VbJqnsjoGxKkrviik98fnzzXj1gD4tmAK1fVuwpLyZS4WZKzLy3f6e4a7JWIGWzR08iyyeN39OT
	womY1WXo6wjrfzZrowxYrAMpB9TABFQ8z2VX4Rm3uKS4mW0/LBYHuuHDSvxgw1IVS0i+44csTgc
	o9pbN68yJ3hM0Erdl8zkOeGXaNGBiMIfdrKjguCLPRBJDKEiDZEiytKfsFyf7gM6
X-Received: by 2002:a17:902:f686:b0:2f7:5b24:36b7 with SMTP id d9443c01a7336-2f75b2436c4mr12072955ad.37.1797874660745;
        Mon, 21 Dec 2026 09:37:40 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:56::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm48840565ad.30.2026.12.21.09.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:37:40 -0800 (PST)
Date: Mon, 21 Dec 2026 09:37:39 -0800
From: Joe Damato <joe@dama.to>
To: zzjas98@gmail.com
Cc: Sunil Goutham <sgoutham@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: thunderx: Free the RBDR page cache array on
 teardown
Message-ID: <aylj41a+Q/DmSwJy@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, zzjas98@gmail.com,
	Sunil Goutham <sgoutham@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261215-kbug-l3390-v1-1-b5ef623e80df@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-kbug-l3390-v1-1-b5ef623e80df@gmail.com>

On Tue, Dec 15, 2026 at 04:24:55PM -0600, Zijie Zhao via B4 Relay wrote:
> From: Zijie Zhao <zzjas98@gmail.com>
> 
> nicvf_init_rbdr() allocates rbdr->pgcache each time the queue set is
> enabled, but nicvf_free_rbdr() only drops the page references held in
> it and never frees the array, so it leaks on every RBDR teardown. Free
> it in nicvf_free_rbdr().
> 
> Found by a static analysis tool.
> 
> Fixes: 5836b4429777 ("net: thunderx: Support for page recycling")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/net/ethernet/cavium/thunder/nicvf_queues.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/net/ethernet/cavium/thunder/nicvf_queues.c | 1 +
>  1 file changed, 1 insertion(+)

Looks like a real memory leak to me:

Reviewed-by: Joe Damato <joe@dama.to>
