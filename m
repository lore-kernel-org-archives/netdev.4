Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.81.61.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798759974;
	b=apFklloY3Wbs7dD1ezlpV6zmh/HYkiMBsnGQTX3OFBXCsDsyjdgl8JiwgNO7MvEv+HSB
	 yNj26SCJ/HRNjBbc+n03IGv8GiAYirl5A2gB9qcDE7VWBNVC8wf8XPaxHdepErefk7LiT
	 07dM/vMnqMAFCnA0BgjuqpD1dGBLhMkkGQDaegS+89OYHlZsXl8eUevItJSPvCcLqgaXA
	 /uhjQitjrsQNvjb8WlEfj2H1jcmfN2KQq6x7Vet3B1/sSeY+WXRhdEJ/Ocq9M+r69eWdc
	 K1UW+IsknsDsp6ce+nQ1Tba+ga7zj6WwV2fq+VgTzd+unYz1yva7ZZK+A+EbHfNdh4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798759974;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5d3+RlRd//OKyyIUj5hVc/XmBXCt2wXSRghxdJ9jcmo=;
	b=VMuWw5xXMJ7ANIvD0HPQfomIW1aZjM8lMIZg5Mp1z70dRkuJ1WPHP/EpCSXEn0H3z2vT
	 01rzRtysJ/c47VmbPpN5MPLwbBuBvUHEeX/F7OWfJJP9W607TQqtaxvf6Pn1t1UNls+yD
	 DPM7mCW8aJfZ2CBMeYnzMRxhWuzrq+qA2G9nD5L9nIV9uKImdWBOL1/OGGM72slJbEvTq
	 XHee3kSV2aSVWHlXN0iPy5u57HDpKoUa6Xv2DGyg6+JFdIIxBO2HALoAfr4w8Sibj/WE2
	 SFb3oCPuRY+OfkLYJfquFYPWpKQGlwAR3oZR+oleepHxuo//WxWWTzYfhZuU379uUGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onemain.com;
	spf=pass smtp.mailfrom=onemain.com;
	dkim=pass header.d=earthlink.net header.i=@earthlink.net header.a=rsa-sha256 header.s=dk12062016 header.b=nE7snjFf;
	arc=none smtp.remote-ip=51.81.61.67
Received: from mta-102a.earthlink-vadesecure.net (mta-102b.earthlink-vadesecure.net [51.81.61.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99207606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 23:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99207606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=onemain.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onemain.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=earthlink.net header.i=@earthlink.net header.a=rsa-sha256 header.s=dk12062016 header.b=nE7snjFf
DKIM-Signature: v=1; a=rsa-sha256; bh=5d3+RlRd//OKyyIUj5hVc/XmBXCt2wXSRghxdJ
 9jcmo=; c=relaxed/relaxed; d=earthlink.net; h=from:reply-to:subject:
 date:to:cc:resent-date:resent-from:resent-to:resent-cc:in-reply-to:
 references:list-id:list-help:list-unsubscribe:list-unsubscribe-post:
 list-subscribe:list-post:list-owner:list-archive; q=dns/txt;
 s=dk12062016; t=1798759955; x=1799364755; b=nE7snjFfYM0O2YyyszT+OGC+t6k
 VdKxBlyW+S6BFZJ5P3s30ga0ribVp1izhxwUfBa/MY6pXp0G8XeIdWjG9vKce+Cm35FzmLl
 5Rz0osAx61G7tf/88T+0h+OhcMl2OD+7V3fDiq/pQnc1TApKgwjToGCLSxz3CiOAtq64a3/
 NAOqiBgwPC/Gfb5mkNvCp9IHqF02nmjC5LxY10cnjlwklPzTQD0yowFMySCmhgVCEOFiZ48
 8iSj1f//6xpptUAmqh1yNYuOWvnlsTSFkAgHnIsinfKsLiNpe6dIunwcDSLqP+NlQhY8pEZ
 qAdZCfclTqF4R2G2bJ/3pCMOWYTJJOg==
Received: from [192.168.0.23] ([50.53.240.171])
 by vsel1nmtao02p.internal.vadesecure.com with ngmta
 id 8c5af4c8-18f67aa3b10ff224; Thu, 31 Dec 2026 23:32:34 +0000
Message-ID: <656a091b-97e3-4ee6-9da0-f536e099adfd@onemain.com>
Date: Thu, 31 Dec 2026 15:32:23 -0800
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
Subject: Re: [PATCH iwl-net] ixgbe: do not handle VF IPsec requests without
 IPsec support
To: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
References: <20261231230849.516139-1-omermetekaya0@gmail.com>
Content-Language: en-US
From: Shannon Nelson <sln@onemain.com>
In-Reply-To: <20261231230849.516139-1-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/31/26 15:07, Ömer Mete Kaya wrote:
> adapter->ipsec is NULL if the security engine is disabled in the device
> or if its tables could not be allocated. The VF SA requests do not check
> that, so a trusted VF can crash the PF by sending IXGBE_VF_IPSEC_DEL.
>
> Reject the requests in this case.
>
> Found by Sashiko. Compile tested only.
>
> Fixes: eda0333ac293 ("ixgbe: add VF IPsec management")
> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
> ---
> How to test: send IXGBE_VF_IPSEC_DEL from a trusted VF with adapter->ipsec == NULL
>
>   drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
> index bd397b3d7dea..a1ffb4530f17 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
> @@ -883,7 +883,7 @@ int ixgbe_ipsec_vf_add_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
>   	int err;
>   
>   	sam = (struct sa_mbx_msg *)(&msgbuf[1]);
> -	if (!adapter->vfinfo[vf].trusted ||
> +	if (!ipsec || !adapter->vfinfo[vf].trusted ||
>   	    !(adapter->flags2 & IXGBE_FLAG2_VF_IPSEC_ENABLED)) {
>   		e_warn(drv, "VF %d attempted to add an IPsec SA\n", vf);
>   		err = -EACCES;
> @@ -988,7 +988,7 @@ int ixgbe_ipsec_vf_del_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
>   	u32 pfsa = msgbuf[1];
>   	u16 sa_idx;
>   
> -	if (!adapter->vfinfo[vf].trusted) {
> +	if (!ipsec || !adapter->vfinfo[vf].trusted) {
>   		e_err(drv, "vf %d attempted to delete an SA\n", vf);
>   		return -EPERM;
>   	}

Much of this was written assuming that the only way particular functions 
were called was through a path that had already checked for the validity 
of adaptor->ipsec so as to not have a lot of pointless "check for NULL" 
instructions.  If this is a miss, are there any other misses that should 
be addressed?

You might look at how this is checked in other functions, such as the 
top of ixgbe_ipsec_vf_clear() which gets called by something that 
doesn't know if the ipsec field has been set up, and keep with the 
existing code style.

sln

