Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992038;
	b=md6kBFxcCqJ8H2wYq02UtGMTIQaAD6JT41blY8JdmE6CzuB66MZkzD4ayMv/k+9nU6yM
	 jIz9dXwQyuy5EZmrXzW1IVMyMEn/3Zk5U4G+f91nn4JltjmJmKndRlViflKPKssWyGpFL
	 vWC49gANYH48/ELsFPATsr2gKt+sfH9BV1Ikgm6UMnMT+lFtfjsAeEpkLwlpJqCOjZ+7P
	 8ODwAlAd3sWc/+by5VGGG0O7skrP+Wme7GG0Qzp2YRGM1GXO62xWXrjEiNPfizKhbmYtw
	 dyqGgpJZZPa8XKvFUGCQCxyhOHxaF3i7vkL8T7B3hB4hxbG87qov1xdmIXDxz633GEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=m/vJI8BiHjQEPhCL6G7MXoLeHdt6HfX47RsJiIdAaXc=;
	b=Jf8CuSaOAEsuT32HpS3AvbN4PdBthozHtGZEertGCh0pnPBXtQR1n5ZBZJINt6cQKX2H
	 QAY1i8qstJAK1ijMQek8gTbI9BeLFE7qwqoRqd51LIZJzVcz0xowneZhQ+ILGhi3xUYwn
	 QUC/NVPUdfilq6seHVU5bBTrtR6+de/4JpP208VwGIEldGN4oRnI9py8EcGjdI8LE7sOg
	 xM5rDhWQMNaxx3GS0Mk7np6ylzG3psRO11iuygYmUdWFJsjDhIAUc683LQ46adJlqskgn
	 /gJv2NRRHgIiC/XifYEyrydPL+rw6r4BybxWQPMfwR7X1XhPLnYw62i3kWNE9w9/Egw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=PUKJrCdx;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0A1606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 02:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0A1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=PUKJrCdx
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so629563a91.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 18:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797992033; x=1798596833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m/vJI8BiHjQEPhCL6G7MXoLeHdt6HfX47RsJiIdAaXc=;
        b=PUKJrCdxJTjHB3dLlZSy1yXhPZd5Nh1JBOejXLpQu2BxO6ZZKfSOcRfVuOcosTd7cJ
         FuhsY2zN2ht9bucKs5/Raa+luURRRk0uTqp73dmvf+Ly2vFxetcCTxjHqznWLReiFg7w
         OgAIZUvP5jIUxpUPGQeYGbvZaKLMiIX2vUs8ffE2ZQlxKAmdDdMj2OYO8tZ6xbfqy0sK
         CnwG20oA2ZeX65Zqn/xvxT8V9JQCuXM3/wzvRjdtq2fltAUjTnMuT3L4fDsrGzHYO4et
         L3+MIHsbZ26CdmBPTXPvEXJjPvPZTSvPpsxuBlKVyK/4xpVpsy+OT3Z67McPw0f2iuSe
         s5ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797992033; x=1798596833;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/vJI8BiHjQEPhCL6G7MXoLeHdt6HfX47RsJiIdAaXc=;
        b=dHNYVkmzV7RcCrZiN0Ypg+1usz0HHMR6loxcxujjCwbCAXXisEcwnlfWrUxXAAcrR3
         hr2WnyI6P7mspfF2bjnM638I8LIctn87W3hB6EkGqzTC33bB5rMAUCA0PVIGhJGBmcOF
         7qqSwdOeJKAU+DD45LSol92T97U8z3pDCPHzyUgESTXzPTPb7Rrrm70d8gjrMP/ipAE5
         uhd6WaVzGRVgXTGvbVna4h52lDYTizXj6w5Sznuh/8hkBJkvZYXL7lv3W+QvX/AKmYpJ
         jQYOeim/BT7L8PCvSatKSEAEKnnA6Xllqdzabr/N5VODXQD5gTctEMSntwui9vjDJ/iC
         ibIg==
X-Forwarded-Encrypted: i=1; AL+hErGQJeDARPhM5OjC/1dI8SASRt89/zZMcRK+R9kvQP5mgCrTYiAU+Cy7NZUNvoA1bVrFaKUgIyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnfsyhC+eooj3N0ms3vK67Q6gAkESssQ0rlAaB6NFrFVLURXcf
	YpPEvlCrQlzQHknifaS3fJ1XEUD8BRuXVeRK8bd+L927IeJM/iANSJYA6YIzlCysiao=
X-Gm-Gg: AZFdTZeESbhQkSJNOy0ChO/8yntqyXQuAx3n+qVlnLSBGt0LXyGQSSZvczbXKvYAjAT
	q9dhb6TlzMYTmLmfhGGOVH7grz4zw4oSqKIfco3rd5Y6cNWFerSMaUK3yaiQ70l/6fphm2aQahT
	W5EVReY7lCAVhC0IWQCA4cvrvXhwWNhhn1Smgtu0rTliL/xbICwrvngjLM1I/Tz23mvzkEBgyCJ
	bodY6/K6W4YHgHQSu+T948hqySGVEJdiSTTcpZ5+0qEZjJHbAzcLnCskLhnHjdQdnGcIamTF6Dy
	8LcNe+z+XSgza8MTcIRH3Hd5Wp6H6RSd1zb/Skj/w43WP/UEyG4eDLXMDzuL/qqF82LrQkjFLqB
	kNwzuNinS+fJbIlI8omLg8OP8ydBlBL5OikQGefUdAVSMAApJUYcMnGZ/1rm1V/uUQiP5ntFeTr
	yk+a+S2/f9tbApABuSg1zKMg78Ue7H4cafBYoUvyRca7C5kicDlmvA3Ng9fHAyqOM10UuZiILsN
	aK4Bd7burKN+xoir/4gvlWKjBEXIBlEni8WC72W8yuYp3cjVtLbRokt67O43w841Ul7V8/jkoc9
	xTmdIi7YNlG/Jsf9lQBjIk2VABRBYB80NPTuH92l6Q6pyN0B7HkHQkSt/eERDw==
X-Received: by 2002:a17:90b:3c46:b0:3bb:bda3:b33 with SMTP id 98e67ed59e1d1-3bbc4060688mr2781811a91.46.1797992032725;
        Tue, 22 Dec 2026 18:13:52 -0800 (PST)
Received: from [192.168.0.226] ([142.179.127.166])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm267633a91.3.2026.12.22.18.13.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 18:13:52 -0800 (PST)
Message-ID: <155824e5-b740-4fe2-8c5c-bfbfad970405@t0.technology>
Date: Tue, 22 Dec 2026 19:12:26 -0700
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
Subject: Re: [PATCH iwl-net] ice: xsk: fix leak of the Rx buffer array
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Michal Kubiak <michal.kubiak@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>
References: <20261216231711.8020-2-gsmecher@t0.technology>
 <ayr8goQim7bviVN8@boxer>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <ayr8goQim7bviVN8@boxer>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Maciej,

On 2026-12-22 15:41, Maciej Fijalkowski wrote:
> On Wed, Dec 16, 2026 at 04:17:12PM -0700, Graeme Smecher wrote:
> Thanks for catching this. The fix is correct, but I would rather remove
> ice_realloc_rx_xdp_bufs() than fixing it. We have a good clean-up
> opportunity here.
> 
> It is a leftover from before the page pool conversion. Back then,
> ice_setup_rx_ring() allocated the rx_buf array and ice_free_rx_ring()
> freed it, so the zero-copy array had to be swapped in and out when a pool
> was attached or detached; see:
> 
> 617f3e1b588c ("ice: xsk: allocate separate memory for XDP SW ring") and
> 7e753eb675f0 ("ice: Fix DMA mappings leak").
> 
> Since 93f53db9f9dc, rx_fqes, which shares a union with xdp_buf, is created
> in ice_vsi_cfg_rxq() and destroyed in ice_clean_rx_ring(), so there is
> nothing left to swap with. xdp_buf can simply have the same lifetime:
> allocate it in the XSK branch of ice_vsi_cfg_rxq() and free it in
> ice_xsk_clean_rx_ring(). When the queue pair is running,
> ice_xsk_pool_setup() reconfigures it through ice_qp_dis()/ice_qp_ena()
> anyway, so it does not need to touch the array at all.
> 
> Something like below.

I agree this is cleaner - it worked on my e810 (including kmemleak). I 
can send out a v2 tomorrow, but really, this is your code and it seems 
more accurate for you to take it over (with a Tested-By or Reported-By 
if you like).

thanks,
Graeme
