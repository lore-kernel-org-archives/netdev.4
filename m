Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813320;
	b=suYE3bfzvdV0Bdizn6aPcLMCCfoBYxvdofRR954G0WVbf2D/xqDXgghCH1V7JBjx2NtZ
	 Gru7zd2GmZqvIV6udUMU8z6K1NGQn+OFEDJOxaiuzRFOPzEB6hPPttGVHAVsQDjV5OZGy
	 A5izX/mgM9ElosI07uLibFk6rGgiO3hKm3FWPMrJGI0HydOnFp+LA3QJOrblSWELCnzVz
	 akrzZtjiLuY7W/XyKv67qW67adU88QGlhz0QmQdvbj6jN9wU1ZOP22JUB2i/VNi5Vmaa7
	 TpovvSDAhIvuNzaaXLjcQccUL9pVvd/dFV2/bu+k2j4VKG+HGm+X60IkJplIlatBnuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813320;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fW6sdN2qDjjeTPyTTrD/1YmM1DZ1CmpaOQ01AhIaK50=;
	b=fDTvygxkR+jAJL7q+lijTLkQnBkiXyuS+ywYyVurhK4XcTS2sFOf/4sccNYjRT8uYY8d
	 pKcrBR+vfrrymdWJpPE6IoJMv+DgHG+gu8SbKO4nq/lPd1FlhK8pfzGLwd8GsBlVqycQJ
	 tPc8OKkm8LEFCPfV2gq1bct0VxbM33JMoukk5J+4+TRahCkCyCEqXwvB8egcdEGZ4lMck
	 IEcFN4QrCGfhaSIkVNABERLPPBEgWeteD5Q8hnnAuCAWdPYmYchmiucV/hZ2862mbxLdl
	 p3y1r7C5uz60cMjfLxlZg8sscJm5g0u7VjOrMpIIxS4M5yoJZIzHLZsXNmyrTSA/pUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DvIeFtBs;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cOEx8ozk;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E399606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E399606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DvIeFtBs;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cOEx8ozk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796813319;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fW6sdN2qDjjeTPyTTrD/1YmM1DZ1CmpaOQ01AhIaK50=;
	b=DvIeFtBs+J/xCrckjC4kX1lnTxOIwurDvyGkffFqu8kOmlg8r2pg3a8npB1kA/qPfeYQdb
	skrW/nzTY6skMbIR4LHCWQPkvml+2fnUoUh3XRMdvSRxmerj1FUPsnoKX9rLOKje3KHLlJ
	S8Mg7B4e/aG0D0sHQtP6+pKqDNCS5s8=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-310-2uoI-5LYM9q0g8FvQIppJw-1; Wed, 9 Dec 2026 10:48:37 +0000
X-MC-Unique: 2uoI-5LYM9q0g8FvQIppJw-1
X-Mimecast-MFC-AGG-ID: 2uoI-5LYM9q0g8FvQIppJw_1796813316
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so6014605e9.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 02:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796813316; x=1797418116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fW6sdN2qDjjeTPyTTrD/1YmM1DZ1CmpaOQ01AhIaK50=;
        b=cOEx8ozka6Ye3O+5kIiWZxo+7IYWStGOKc+IVkq3e3wPufLV7Ce3J1ecPyINBMIk6I
         gtSOSVpJPjPDoIn75txrp6Pgjx+LNRpxuh+sHAuVsgBhaXACT1ITUCsos7zuicgBMjT6
         ukOFKKbOHsoUW0qRtK8PUStdNNHuhj9Jf2zcT5GjhHr3jaeiTdxSUHPqzWye69/Rxidr
         G2I2NMypHPQYXc64f0m1BJDvCPnZZx2WqV1vjgmTfmV3a3wUf/bJu4+2u1ssV+nOO2qE
         SSFn7N17IKygIjcbxRiU1t4rs1cnOHUItASOpMjVJBeNWpRIcqxjbB1XKXb5opQfisuD
         FHmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813316; x=1797418116;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fW6sdN2qDjjeTPyTTrD/1YmM1DZ1CmpaOQ01AhIaK50=;
        b=ST+QSQ5mGTiXsRBxxGNt+J1iVK+xwcIR450wWDlldW7u3bbxuqx6cbkoz+vR0kpfMc
         SRVixf2jOh5wZmSc7h9u5w482yB6nTN4cCq6njWFNFYxVp1hHVXOuewe60jDi2v1sMvp
         piGDIwvGKc9CwwFRzzQqHlZx8IhbYccCPl7NNHXHhxopj18zPutT8kLjpbBThb+nd1G6
         /n8nzTG26VLlx0CFX6ulUI/tbaEM+vtJXLOjR7CnKENcX2GuYUvXpkfrOnvAKy+SNM33
         fu5KfGsJpN9R5iPk31LKk0rF8ggFa/UUFNioxqNMeNTYJdMgGpFalBnA4D6zYSXfUWw7
         Sg3Q==
X-Gm-Message-State: APuU4Z8xfAhdrRMjmPKVgbbAQVNTcvUwqZKKws4K020s/O4icjGCAv8s
	ruOSzSEgvmmpHRwNtyJ61Mm2fLoFGMXcVh9s/yArpxsKuePpt8ZXWgKSXn5kMfMJyQPdOr1iROm
	5ZLmnYS8JJlJE/99+oFIdqnq7/w8SPvJSFxYX/MXMbexyJgzfSbCKTXxovQ==
X-Gm-Gg: AZFdTZeiRACNpY+PrU1Kz50K+5xxmC5EggJA5A3HfzAe3qQdh+zP8bur1tjsCLo9WRk
	ZpeXV5LLYtcpmQaCKpdT2OEVwXgcgnF+Jax1wygTZSTqCX/Ana1/gh4atC2bmdEEILexvZQ9YFQ
	r/aTmycYMaeuJXgX8nZ0htnVoa0DwmMZ8+yCcX6nJ+fEDdoq0Z4CkdBSrrCIMt1Sb5tvi8dozq0
	MhVAiMSfvMSfwGbmmDxJTVEMErODPtIwbviYGiz2HJwwBXLD/hbpp8NadouEWVrmGMj1++k5jO5
	Ml93B8YmyMONK94a/bLEx2wmeqFaOhAdVNXgyAUTit0lAn7LdTDZ5E+c0A0LKXYbxuJ/uSAAD6K
	seO+p5PkTQVm7HU3Y90ps9m8iP2kQDF+CnkwdK7U9xD4F0bt/zTC98J1nsBJl7SkMMtDfoTj7x/
	oHGazaJmoyRRk1Hn3sHnselJJIjuKxOLarMcYmC8bZPwc=
X-Received: by 2002:a05:600c:a49:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bc0ed410eemr42838245e9.20.1796813315589;
        Wed, 09 Dec 2026 02:48:35 -0800 (PST)
X-Received: by 2002:a05:600c:a49:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bc0ed410eemr42837805e9.20.1796813315178;
        Wed, 09 Dec 2026 02:48:35 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad090sm23094675e9.14.2026.12.09.02.48.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:48:34 -0800 (PST)
Message-ID: <9ff975a6-5416-45d8-9715-a0050cd0e1f8@redhat.com>
Date: Wed, 9 Dec 2026 11:48:33 +0100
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
Subject: Re: [PATCH net-next v5 2/3] amt: bound the source-state work of one
 Membership Update
To: Omar Ramadan <omar@blockcast.net>, Taehee Yoo <ap420073@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
References: <20261130095059.1301582-1-omar@blockcast.net>
 <20261130095059.1301582-3-omar@blockcast.net>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261130095059.1301582-3-omar@blockcast.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 10:50, Omar Ramadan wrote:
> The relay applies every group record in a Membership Update under
> tunnel->lock in softirq, and ip_mc_may_pull() is the only bound on how
> many records it applies.  Each record walks its group's hash buckets and
> sources several times, so a report that names the same full group in
> many short records costs far more than one that refreshes the whole
> tunnel.  At the current defaults a 1.5 KB Update of about 180 empty
> records against one group already walks the group's 256 buckets some
> nine hundred times.
> 
> Charge each record for the passes the mode handlers and
> amt_cleanup_srcs() make over its group and for its per-source lookups,
> and stop applying records once the total exceeds twice what refreshing
> every group the tunnel may hold, with every source, would cost. A report
> that refreshes the tunnel's whole state uses half the budget; one that
> exceeds it is truncated, as a lost report would be, and the next
> periodic report restores the state. A record for a group the tunnel has
> no room for does no walk of the group and is charged only for the lookup
> that found no group, at most max_groups chain entries. Records the relay
> refuses therefore cannot use up the budget and truncate the same records
> from every report, and a report of them cannot repeat that lookup
> thousands of times uncharged.
> 
> Found by review (Sashiko, on the limits patch), not seen at runtime. A
> gateway that completes the Request and Query exchange can send such an
> Update, so the cost is reachable from the network.
> 
> Assisted-by: LLM
> Signed-off-by: Omar Ramadan <omar@blockcast.net>
> ---
>   drivers/net/amt.c | 70 +++++++++++++++++++++++++++++++++++++++++++++++
>   include/net/amt.h | 10 +++++++
>   2 files changed, 80 insertions(+)
> 
> diff --git a/drivers/net/amt.c b/drivers/net/amt.c
> index 79d68bcc7..125db76e0 100644
> --- a/drivers/net/amt.c
> +++ b/drivers/net/amt.c
> @@ -2157,6 +2157,30 @@ static void amt_igmpv2_leave_handler(struct amt_dev *amt, struct sk_buff *skb,
>   		amt_del_group(amt, gnode);
>   }
>   
> +/* The source-state work one group record can cause: AMT_REC_WALKS passes
> + * over the group's buckets and sources, which add_srcs may grow by nsrcs,
> + * plus AMT_REC_LOOKUPS hash lookups per record source.
> + */
> +static u64 amt_rec_cost(const struct amt_dev *amt, u32 nr_sources, u16 nsrcs)
> +{
> +	return (u64)AMT_REC_WALKS * (amt->hash_buckets + nr_sources + nsrcs) +
> +	       (u64)AMT_REC_LOOKUPS * nsrcs;
> +}
> +
> +/* The most work one Membership Update may cause: twice what refreshing
> + * every group the tunnel may hold, with every source, costs.  The packet
> + * length used to be the only bound, and a report that names one full
> + * group many times costs far more than one that refreshes the whole
> + * tunnel.
> + */
> +static u64 amt_report_budget(const struct amt_dev *amt)
> +{
> +	return 2 * ((u64)AMT_REC_WALKS *
> +		    ((u64)amt->max_groups * amt->hash_buckets +
> +		     2 * amt->max_sources) +
> +		    (u64)AMT_REC_LOOKUPS * amt->max_sources);
> +}
> +
>   static void amt_igmpv3_report_handler(struct amt_dev *amt, struct sk_buff *skb,
>   				      struct amt_tunnel_list *tunnel)
>   {
> @@ -2167,8 +2191,10 @@ static void amt_igmpv3_report_handler(struct amt_dev *amt, struct sk_buff *skb,
>   	union amt_addr group, host;
>   	struct igmpv3_grec *grec;
>   	__be32 saddr;
> +	u64 budget = amt_report_budget(amt), work = 0;

Minor nit: respect the reverse christmas tree order above.

>   	u16 nsrcs;
>   	u16 ngrec;
> +	bool full;
>   	int i;
>   
>   	saddr = ip_hdr(skb)->saddr;
> @@ -2194,6 +2220,27 @@ static void amt_igmpv3_report_handler(struct amt_dev *amt, struct sk_buff *skb,
>   		memset(&host, 0, sizeof(union amt_addr));
>   		host.ip4 = saddr;
>   		gnode = amt_lookup_group(tunnel, &group, &host, false);
> +		/* A record for a group the tunnel has no room for does no
> +		 * walk of the group, so it is charged only for the lookup
> +		 * above, which visits at most max_groups entries of a
> +		 * chain.  Charging it a walk would let a host joined to more
> +		 * than max_groups groups lose the same tail records from
> +		 * every report; charging it nothing would let one report of
> +		 * such records, all naming one group, repeat that lookup
> +		 * thousands of times.
> +		 */
> +		full = !gnode && tunnel->nr_groups >= amt->max_groups;
> +		work += full ? amt->max_groups :
> +			       amt_rec_cost(amt, gnode ? gnode->nr_sources : 0,
> +					    nsrcs);

This is duplicated verbatim a few lines below. Please move to a shared
helper and shrink the comment to human readable size.

/P


