Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508449;
	b=cANjJOLdBf1klUTFsyhIpeW/YsH2nVfppmenYuymLIHObN/4CsnMbCFTamwCbnewtXje
	 jV9/t2k7vLiSI2DZpCKIA9Cq+BbZ0TzPNuy7bdpHanDjWE7y0+HUdYmX7CvRj46NAZsT0
	 GPVRPUdQ3kFSqJNV4iLht607rKyIfSHpYwg2KV2MuWTkKrLj1NJtzf447e8lgRy3GCy5w
	 pKnZrIsOCKQQ701wXjf+94AEEvkKP9loM80DGSnFpCPnzP6+krrQ13muivgJPpioFmB5c
	 OskxZ/YYRVFXk9YOGMxRRlzbtMrRI9mnzBU6gDbiOBteotx0v7ClvSPKzFt0UUs4X9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5L0OHzpLwANdtUUAPZBn469er3urw1PP5Hnatgj29dI=;
	b=wwXY/6WOf6gjUyL/rueS8cmq+intAcVClmCoPCVcJPb1++vigLAiRzv8WLh7ZuzBIq23
	 JFPcOOp/yctmB7UD2BeKlYfAcFC5Gv/+AHQM8ko4fyN37W69V4bqmcp2xjv9mD6r7MpIH
	 G8VymrCoKka0vzyR46g/XLuEUgfDP95kNtVGlyal9POe5H2aYM8GwnnJYuEEUfgXkPB8j
	 WX1IPr2aRebKTqGD5+NeAC6qh029K5xhYDs7g4gQjNhSLT99FVnnw6UjEwA3jPkkMQ77X
	 eq4tO3SZAt5P8HU7oJLMHVMRr131qYLjODb3N5aCnyzozEIueKAJp642dDoagNDgOmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Ol8DEGc2;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A40606A334
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A40606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Ol8DEGc2
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so8555435e9.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797508447; x=1798113247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5L0OHzpLwANdtUUAPZBn469er3urw1PP5Hnatgj29dI=;
        b=Ol8DEGc20f5n+UATNtwPZCL+/HHPi/oGabCGSlMMhqNSEqbP73w/mwtwkX39zxAaXt
         ounCODyvfplSuwDUOkisa6wg4pIMpQc9gB1AzNSu93afNcSIlma0QIC4dg9NT4sj5jeK
         W8j9h4ULgE9HHtF5OenWAh61fo7yUysOdfNzp8jmZY9IXME61TYZSWe4ZcG/V0rexYAe
         tkeBHs+tX43iQCQOCtIjE0WQzRC/BSijX0dBW6wV2W8DlJKdooyjlg++9mBrfgf5qbig
         yFXvQiilcMcfsC39MwLkCuHmnktIgedxuOvHr4kNZiNRp0Kgk5rhwEg+8hnZE7Xa8pag
         KIdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508447; x=1798113247;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5L0OHzpLwANdtUUAPZBn469er3urw1PP5Hnatgj29dI=;
        b=l6F9WA0XwjNvyGxl5xR/XJ/fZ4ACQqlXpyqsY/RVMma6nqBHPnjrZpYGmJooGioz1X
         hJpvQSGtWqRibalPJdoQW9Y/AP83/olknTRsfE03ppJv7S3l5//ckiRERbyMzfWfljgG
         SdhoDHEZfBwXHdBCX5h0h/pOiW5xSaFYv9kaoxIuJWnTo2hhUCC3gps3IQ/uj+2Hx+k7
         q/9XvGoiTUfkjaLkB1NUEFQtUR6ap/7E2T4jK4npBwGSdWDf+0B/50TO9+zzNRlCgfdp
         TyFkFRa8gO6H8MVwMIr1Ofyic9bSqzEJNmPdvZalxFTxxXClHCmFR0wKgtehI1oitz5C
         +yjg==
X-Forwarded-Encrypted: i=1; AL+hErEFOuqK0jOBr6+v2uMFIN64/drSSVjlkp33VarXhbFNXN65tWFO4Ud6/F+2CaxT6E2hLcYIsm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh8c78ndJY6ti6xrhvL+6fneYhjjFnEOhQinGZATdSN3k3mOWd
	ubf3t44Ea6aHQ5ftNB8ByvEMGoY1AasjotUZo5FT7z+Ua56qpxNHziXyqwlh9fbYB1w=
X-Gm-Gg: AZFdTZe46KVmOsbkTOdXBRaEtzWCV+enoTUEfigfNs4FVqxmnrcMB3WW0Q3fk49KHkh
	3xvzui9d6tVZGpX4Xf5AMXu4UaH86Q/RV6G1LzSzp24LJ34H7IMhbrgAuFEN1XhWTvrMC/CVIZ7
	8PIsqfmB4XMm9RKjmv6UPct3hpYn3wYawJI8YQkn7g2NGRqGEPo+rlCYGEXn+o5ivuZmoWfteBL
	eBaIBXaw5uuE5wlA1hYHHH9nfjyRvDW4/7p02QSbRfO5CvYE4qhpZqiUCy96d5gL/BkBEInw78u
	stWXT2NQQZHm3GcNyatJB7sQjfTmaXK2s+KK8uR0AmJaZLvtGk0SdkbT6Wuvlxwv5MgT5sGIvjV
	q2R2lcBNbDVLvLIgwck560NwlUinaQ8/BKAZOwRoKgiuGU1S+z9J92nAGcc4G6rFyP9A7B4Nu3Z
	ME0n0/5C1e4pCQQifSTsmBpWk2ZgG+UajCrp86grTOChpymqPUpAKSjn4zyvWJtJUUzhJiKdl53
	/WUKQAo4WAXAWL5x3vCvfhCMK9hwiFvM5Np52d77u2o0ZOYSpX107+ErNnOO2peA/lgt21n7Tnl
	LNzsLbkZy+2Ff8lW/H8seSuO/MTr+NohUfHM7HTZwSZZYIA7fm1XRTagomhkibI3vLFane1qXh0
	vxhSY
X-Received: by 2002:a05:600c:3acf:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd9e0f34d1mr30928125e9.4.1797508447424;
        Thu, 17 Dec 2026 03:54:07 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm171272705e9.9.2026.12.17.03.54.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:54:06 -0800 (PST)
Message-ID: <3e8a6971-dd7f-4e70-8e3c-28f14813ed59@blackwall.org>
Date: Thu, 17 Dec 2026 13:54:05 +0200
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
References: <20261217115001.918841-1-razor@blackwall.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261217115001.918841-1-razor@blackwall.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 13:49, Nikolay Aleksandrov wrote:
> Hi,
> This series lets several BPF programs share the XDP hook of a network
> device. Each program is attached with its own bpf_link through the new
> BPF_XDP_INGRESS attach type, programs are ordered and queried with the
> bpf_mprog API that tcx and netkit already use and a program returns
> the new XDP_NEXT verdict to hand the packet to the next one. The
> existing netlink and BPF_XDP link interfaces keep managing a single
> program, which runs after the links.
> 
> As Alexei pointed out, the series also needs acks from netdev.
> I'd greatly appreciate it if someone could find the time to review it.
> 
[snip]

Please ignore, had a problem sending the set and only the cover letter made it.
I will send the full v3 series with the cover letter in a bit.

Thanks,
  Nik


