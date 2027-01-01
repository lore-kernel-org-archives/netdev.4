Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765417;
	b=CiGIJAkLWX69+MnZJ5mcfUqXHGWif5AEX/PGausMdVwRySvMrxKOQ8Hut19s0rVq46IC
	 GxIAeEl6f23hpmSc/oUrY6ugCjHfV/W3AhCkNBzmZu/HFwa4PCqV7SiqbFg42x/oTtafW
	 7dye7o8uoQm77/jQLYk/eE0N4POaxvLgEUR7xB2sDzKBFnicptECNSm7PT0GN13326sY2
	 /wOXVCNcA7BW1aloB/fjJ5Ejs3r65dRO6eYcklxVcUDXknHsUJBiSojeDkMaR3Qhzs+fh
	 XaJdIFtkd2Nl1IdO61bAHeWS0NDpg9PqK+/5nECGOK1HjFk/F1KkJP1xnRzSx3dUjww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=V8wJEJmeQEYCEQarPxsHdjtEMG8PFJTmAm/4byJtt4c=;
	b=o045WUjX4Yl/IEOaJ9vCdMmMwvXvZAEv6Pa03zoCdwnMogL08wC1Kmr+d2ldkimbc1a9
	 yGzJRqeRTwASYVgWA3UcuNJpTUppNPxh6el/gmZ66IsZPRRUqBpuH+kmWy8Bqg3nm5H6H
	 +COtWB4OEbxDUMJ6na5CD8+rPwLepDsHJ1qD9sjlYEmIV1fokip4JxcPCYL/dWVz183Ck
	 dnXjoWKVHeIllbQRmZGzaGxf/HJ8BtletQ7/WwAliIU7glvp208Y0sEpbaWNrkve6A23N
	 pDJ4AfP+oJz1JQz+VRQhRqsLFG1Wf+d1vdnV3R8C2eWYR+UtC8yObMN0dIOBQNnGm7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lNhGT1GW;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F81606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 01:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lNhGT1GW
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-924766feb7bso68707236d6.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798765416; x=1799370216; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V8wJEJmeQEYCEQarPxsHdjtEMG8PFJTmAm/4byJtt4c=;
        b=lNhGT1GWEwrwQi7BvpBhpYWdBw3saX0If9M9Zhd76VCxhhhgR+oUT6+ggIDXodJ+N2
         rhMFVplG3V80ogcvx25Y3IjSnVroLcbuRUj3Vr0mMpzWheHeYFlEtbfW+0dAL1hO01d5
         PgxCY4TxV3pMObsNbPRLtp/BNnvan5u/X5RoousfF/4xrcAvwcLIp5+ss4ikQPl9vEz/
         s/GQ9Ey8T6RJBCiel2KhJyUcxcIC4wbONGBmaVh7kYMDSuRPl4XHAgkEnwuK8L5RD9Eq
         aUWVOqogH0ZYIKifT7ReWLNd3RWtaZFsiVSgoWLVyfNbfiJ5xKAN76JlFvK2UvsEoxKx
         IAcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798765416; x=1799370216;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V8wJEJmeQEYCEQarPxsHdjtEMG8PFJTmAm/4byJtt4c=;
        b=tKBt+fot4p8RtwJmejXkOv6xVjsFayIHTz24wld+Mx+urBFw3p1yepRZujrQt+b4K4
         1GUuQzbpVKg1Xpq8Kgx2dzkvSicBJEiKXMFLltb1knNJ9F2tTW3qQWU0f+0nnzUSV35I
         E6kN6dVLibDIFGXAWDVndfXdI4JlPTW9xGqiegeXF/w/9evHLNnir6uTd6DxnYvjPrJP
         ImD7YJTimlRDbbCudEHTa9qqwCx4tnNGi2p72T0U73U3ZmypgJH51owlVmkybtC2Ujwq
         YZRVbeGs1ju0C7xJa6/IsJXoTaVwW5pb5feFzK8L9nGf1mfaiaSB+31DlAzdtVBHscmT
         U41g==
X-Forwarded-Encrypted: i=1; AL+hErFetdFlUmGqxEfffgcOEClIvy8e6/E3ZDx4O+TinKNeSipjE63o9OSSfZQQLx3x6ktVDqm59IA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPW7EZ7g2Ry49PROdplD8RC7i6Q9ht9MmmYTGCpPDGqXaeN2Em
	qF2H1ENcMbZCgdPYaR92eRhHfi6FC77R3Yc4Jfju1f3ilzZljSlxmwkDtEx933IpQ9EYbGsHqby
	wXQCK1cIpRw==
X-Received: from qvbdr14.prod.google.com ([2002:a05:6214:8ee:b0:926:4aec:6726])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5546:b0:924:99d4:7534
 with SMTP id 6a1803df08f44-9249fe87cf2mr513349166d6.51.1798765416012; Thu, 31
 Dec 2026 17:03:36 -0800 (PST)
Date: Thu, 31 Dec 2026 20:03:35 -0500
In-Reply-To: <20261226093115.7002-1-ylh440104@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261226093115.7002-1-ylh440104@gmail.com>
Message-ID: <willemb.1777171aa285c@google.com>
Subject: Re: [PATCH v6 net] net/ncsi: fix use-after-free in generic netlink
 query path
From: Willem de Bruijn <willemb@google.com>
To: Yang Luohan <ylh440104@gmail.com>, netdev@vger.kernel.org
Cc: Samuel Mendoza-Jonas <sam@mendozajonas.com>, Paul Fertser <fercerpav@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Markus Elfring <Markus.Elfring@web.de>
Content-Type: text/plain; charset="utf-8"

Yang Luohan wrote:
> The NCSI generic netlink handlers obtain a struct ncsi_dev_priv pointer
> from ndp_from_ifindex(), which drops the net_device reference and returns
> the pointer without taking a reference of its own:
> 
> 	dev = dev_get_by_index(net, ifindex);
> 	...
> 	nd = ncsi_find_dev(dev);
> 	ndp = nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
> 	dev_put(dev);
> 	return ndp;
> 
> The handlers then use ndp (and the packages/channels behind it) while a
> concurrent ncsi_unregister_dev() can remove the object from ncsi_dev_list
> and free it with kfree(), which leads to a use-after-free read.
> 
> NCSI_CMD_PKG_INFO has .flags = 0, so the query can be issued by any local
> user. The teardown comes from a driver removal path (for example
> ftgmac100 remove or probe rollback). With KASAN enabled and a test driver
> that unregisters the NCSI device concurrently, the following is observed:
> 
>   BUG: KASAN: use-after-free in ncsi_write_package_info+0xc62/0xdf0
>   Read of size 4 at addr ffff8881037d80a8 by task ncsi_unpriv_pro/457
>   CPU: 1 UID: 65534 PID: 457 Comm: ncsi_unpriv_pro ...
>   Kernel panic - not syncing: Fatal exception
> 
> Fix this by giving struct ncsi_dev_priv a reference count and freeing it
> with kfree_rcu() once the last user is gone:
> 
>  - ndp_from_ifindex() takes a reference while holding rcu_read_lock() and
>    uses kref_get_unless_zero(), bailing out if unregistration already
>    removed the object;
>  - all netlink handlers release the reference on every exit path;
>  - ncsi_unregister_dev() sets NCSI_DEV_UNREGISTERED before list_del_rcu()
>    so a handler that still holds a reference cannot re-arm the work or
>    the reset path after unregistration has started;
>  - the release path cancels pending request timers, disables the work,
>    removes the packages and finally kfree_rcu()s the object.
> 
> Fixes: 955dc68cb9b2 ("net/ncsi: Add generic netlink family")
> Signed-off-by: Yang Luohan <ylh440104@gmail.com>

I don't see a Sashiko review, but I have reason to believe this needs
a respin. Please review these points

- Deferring teardown to the kref release allows device unregistration to
  return while a netlink handler is still running. The driver immediately
  unregisters and frees the underlying network device, leaving the netlink
  handler (and any still-armed channel monitor or request timers) with a
  dangling network device pointer and driver callback.

- The kref release callback skips synchronous timer deletion when a request
  timer's enabled flag is already false, which races with an in-flight
  timeout callback that clears that flag at entry before accessing the device
  and its packages.

- The netlink command-transmit path and part of the device reset path can
  still transmit packets or arm timers after the unregistered flag is set.

pw-bot: cr
