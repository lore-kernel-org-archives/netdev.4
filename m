Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993444;
	b=Q5NwEu++Qtp0YvGNrYwcO9JX52NwGJLaqclpyOb0WibpcuHhpwGlBkvgwB8m4e/OK5Mj
	 zcpdpIuNhfY+db1t9i82eEe+Ur2Wa9dBbygwLCqxO2tJ62UhtvDaK41fZ203oHGZyqBN1
	 K302qk2t+85iGLBgLUA5vr3sBOxsv00nC9lbYpX4aYCEnExR5rKirby41wpBu3Hv/ppDb
	 ZS1RZ58yOgsTZyYJNqnb2fo5OtXp49Ew5M8EYfLvuPE4ZeUiiSsmyaZJjvX2erk7EgjnA
	 s8uRzypWNm0UTVQ6lhYd4ZfAmLYAh8tYbAitPN/nSgtEr9AmifK7fRBNdYcdtAv17bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993444;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=nAMZFjdd4CQYsM0lnxPgeQ3qjNADCa9DBzTOkrPH7js=;
	b=jDM8y69xol7nK8X+3SsBsfpzgTNjY1eDjU/GEzdJRasOHQdfU3wLARy9/RZOC3lMKBsn
	 FDUSYIcIkjt5Ql4nobB9O6XElOzskTA+vtKBbYw38aDKsl+onlqJxF9P1T4qWZJhFWwMz
	 0Y3bkcR9K4eCkeuIG+sszHWLu83Qr5t2UGnJeCN2niwBd4B7Y0lTBtARB0PBIfdhv3FEm
	 w+At37tlV0HIVisc1P50cOQPo+S3WIP9DP16vnZ2WOIlHMrwSvJJULXY3gQ4VcGQf2Yvv
	 EgHgH6xhPRNitK4e0y53MtyOLs7cAZ+s2ecPRhj5IL66N9vVsG4iI15s938TqN36gYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b="FC4Os/+l";
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=nhNG0o0M;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11E47606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 02:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11E47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=FC4Os/+l;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=nhNG0o0M
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BN2am5p025904;
	Wed, 23 Dec 2026 03:36:54 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 88BB51200AF;
	Wed, 23 Dec 2026 03:36:44 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1797993405; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nAMZFjdd4CQYsM0lnxPgeQ3qjNADCa9DBzTOkrPH7js=;
	b=FC4Os/+lBtGj/zIytgtgl6m9g1MK+1U+DyH81tECNwhqlbjyuWA63V6QYMCmzDFpEeQ7vY
	Mi4k8ZM4EhBNk3BQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1797993405; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nAMZFjdd4CQYsM0lnxPgeQ3qjNADCa9DBzTOkrPH7js=;
	b=nhNG0o0MR+xdigl0IB0uxyqUM7prY01QDgev2uQ7AiiwUlUqTYpvjztu8JuZHSnpoZFsQN
	yp8bgt+qpAMcj+wXtL4a7B3dRBNaZqj92ZhWIJit5HoxeEs+xQNfELQ9NPRmjcZRSvUU1l
	eEnjJK5sdcCq5G17eOK/JCIeEwwbN6JCdRX//nb/L86vTQqVPvuE1VE82g/vZUlQk4mEh2
	QsGXmL7ms1Rz+WU1Hw9NKa++MLW1W3G7Enia6HuRtfHYPbe/h1fJHsGIyfMZVI7xqy6scp
	vKFANv6x00jpEwCUcZBRnSJxape4NfAzYkT6I2Ux9/UoJMkpFxxgL6jvGiL0Sw==
Date: Wed, 23 Dec 2026 03:36:43 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Justin Iurman <justin.iurman@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
        horms@kernel.org, liuhangbin@kylinos.cn,
        Stefano Salsano <stefano.salsano@uniroma2.it>,
        Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net v3 2/2] seg6: drop the packet if no outer source
 address is available
Message-Id: <20261223033643.70121c3c791f0029bfd39582@uniroma2.it>
In-Reply-To: <20261218160850.12793-3-justin.iurman@gmail.com>
References: <20261218160850.12793-1-justin.iurman@gmail.com>
 <20261218160850.12793-3-justin.iurman@gmail.com>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Fri, Dec 18, 2026 at 05:08:50PM +0100, Justin Iurman wrote:
> When no tunnel source is configured, set_tun_src() ignores the return
> value of ipv6_dev_get_saddr(). On failure, the source address of the
> freshly pushed outer header is never written, so the packet is sent
> with whatever stale bytes were in the skb headroom.
>
> Select the source address before skb_cow_head() and skb_push(), and
> return the error before pushing the outer headers. The lwtunnel and
> seg6local callers then drop the packet, while the BPF callers
> (bpf_lwt_push_encap() with BPF_LWT_ENCAP_SEG6, and bpf_lwt_seg6_action()
> with End.B6.Encaps) return the error to the program.
>
> As a result, a local sender now gets -EADDRNOTAVAIL from sendmsg() in
> that case, where the send used to succeed.
>
> Fixes: 6c8702c60b88 ("ipv6: sr: add support for SRH encapsulation and injection with lwtunnels")
> Signed-off-by: Justin Iurman <justin.iurman@gmail.com>
> [snip]
> @@ -164,8 +167,14 @@ static int __seg6_do_srh_encap(struct sk_buff *skb, struct ipv6_sr_hdr *osrh,
>  	struct ipv6hdr *hdr, *inner_hdr;
>  	struct ipv6_sr_hdr *isrh;
>  	int hdrlen, tot_len, err;
> +	struct in6_addr saddr;
>  	__be32 flowlabel;
>  
> +	err = set_tun_src(net, dev, &osrh->segments[osrh->first_segment],
> +			  &saddr, route_tunsrc);
> +	if (unlikely(err))
> +		return err;
> +
>  	hdrlen = (osrh->hdrlen + 1) << 3;
> [snip]

Hi Justin,

many thanks for the v3. The fix looks good to me.

The Sashiko review of this version says that this new call reads
first_segment again from the SRH passed by a BPF program. This is a
pre-existing issue in bpf_push_seg6_encap(). It validates an SRH that
can be in a map value, and then passes the same pointer down. The
hdrlen read and the memcpy() in __seg6_do_srh_encap() already have the
same problem. A patch for the same issue was posted to the bpf list in
September:

https://lore.kernel.org/bpf/20260917163408.252431-1-weir@nebusec.ai/

Alexei replied there that this TOCTOU issue applies to everything, and
that patching it in one spot does not help. I can come back to it on
the bpf list. I do not think a change is needed here.

Ciao,
Andrea

Reviewed-by: Andrea Mayer <andrea.mayer@uniroma2.it>
