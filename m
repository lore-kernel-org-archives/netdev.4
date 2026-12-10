Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936239;
	b=RYFlO7fxsNGQ9kD9gDFLQf+55xIcp8ffoKUEc6rJwPBjhftC0jC3sJCSZzbHtZlBRFkL
	 028OJnofUuHgiHH+qdDS2NYkLYFbkkC+en2ElsJKsQUplg5Y1iBcJcOpNlLOr7GHYSq8W
	 7ZyulcLhQQgGx8dQ9kxhlP4dkDVp9LH9AFrDvQbLs3WOPhYnMZ8QMBIAA9s/dLn1fT7qb
	 Fu1EksNPWKQjFRMeDQy0S3F/h5AYUUfVJASZADKrkYryzO+xMOzgIjZrEuiQ5G5eRj1hz
	 55nGwTywtuhdq00FF3BuTAlMQ/2DiWYGNzV+8fb4+C/M8EPK3LF5BrZ6ncphFV4THLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XESdnrN6F6VIGl1LjCM9l8cfyT9IsuptuVEeSWotyFY=;
	b=0Abd+9DWqIFzIHuZ8uLyRJU4FH/ScSUgpnVZQRntuoS+GVYRz+Bxh0WHsxk6u5fpEIhI
	 vzv4k6MEVq4ci2zPStKWfPlfFrVi259TPTy0j5LsnfOg6sFg6JfS0ObQd46oXNCPoNXQ8
	 gBFSDe//vkbRW1Dwd4rZGyvFbQU3NI0Y1R5Xv2/VqelbyovSufVl6n9CpoLYdfVNBy/sL
	 1WeU+SesbwMNYvPsZY75Zj4NqH+Of2OSDTnssNOz1yFs4PsZJWKlfHrVOSk+I/CKduid3
	 AWtj3Kn4X4sLNTR7psY65CESKk3BPF/zVfraDqRwEAhub5cqrqMm+nit7oIG17IhPhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tn3rWMiR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEAF606A331
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEAF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tn3rWMiR
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so699a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:57:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796936237; cv=none;
        d=google.com; s=arc-20260327;
        b=M7NS2w9ci7icqPQW86nq5nlOSCU9Xj6/5/fvPaZqegXB2xzQNz8kY069fKNKJJvqm1
         CmeP1xauBseU+p8b5sLx3yK2yq/o58Z1E22EZpzvRJozTHuA8/QhPbRROxQYU9xLih0r
         kf2R3E5PLzBnywM+pULuDG1RIvLHK+HTC68LhGUNqvSl1ECHqIXAas6mixo7/msslklQ
         zicQnwIvPMiYnNWdY6yRxjGz5ANr7PjpnQZ1Mr6TlOLwRhKCOEgTZsbTXXeuvv4ECFKz
         m8Im3EbEpE/k7hhxOSm1b/be9tJxRVVjLfYWSAhpOiFNGSHkMFKVM37itvDrEp7PTRta
         q86w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XESdnrN6F6VIGl1LjCM9l8cfyT9IsuptuVEeSWotyFY=;
        fh=H7x2rWcXaVuBRCi0+gAeOwJCm7JN10ry7smHUJC+ZQ4=;
        b=iqJ83xWDMsM9Vrc2jzRokWbtI7b0YeWsCA4s1y4+REC0JDJ9FkgNlFi7ALa8tZ2zMi
         XgbJeIw4OZzqQ2WsJCLDEVAuwgoc6M11QyYD2gAdyH/3mh6lqj1O+gZuzxPBdNoMmuF6
         k2K1xMY6mbbbvf3oMYOOSvLNFJI8G7D9JbemrZkHLC1oncrUT6j7d8LGHtPVn3StMRVb
         cAGvtIfCSj1NLTVqgEKx7oOnuov0H4y8uTIaoMu8rBe3NSKzTSE/BbEgGtlSVOjLT5VP
         qL1As/t9hejSCFkJLlCh2VkWa9QCHVze6dOWFdqiRMuprGJcaiEvA8+pST733cFqivp3
         w6mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796936237; x=1797541037; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XESdnrN6F6VIGl1LjCM9l8cfyT9IsuptuVEeSWotyFY=;
        b=Tn3rWMiRXmxBMB3txikQv9Oj5sXViHuD/7qFOZyePxHgyMdi3rpCL2mGYZeaf2CFT9
         Z+DACVvmjoa5/FwCrckoOTp5YiSXx/UazVL8EcEpMLn8oXANZ4wt341kSi1Hnn/Oq8/s
         U3J2K6bjFNyXeEXlMpI6T2cfEEb5GcVBFAR3IvduXrUed5G9uK5/tZCbu8P9aRqNeooF
         krnkY4pNA1lEjZIZLCllq6ra4mz+0B0SxujycadwQagx1swH0iRyyumqY5Qc/a5zWzEd
         7nvmGja7OD9o7ahU5YOdI5eak/gk3sX23xXQdHpimWcJUPC11TA4pKh7Bp6SIEIWk4Vk
         h1Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936237; x=1797541037;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XESdnrN6F6VIGl1LjCM9l8cfyT9IsuptuVEeSWotyFY=;
        b=dNS1x4wWduTDQh6AbVNKGS7+WyxC0O4uyWC1bb8m8IY25VdUQvHV9dBowfukXShDyn
         iaPmRSCdcrHhdksdj5HhURrQZPYskHGw00056uSlMoPxRgzX91ks1bQQgEv6Ost7g1tS
         GWGwzF3xjmgzvVwBfpJi7DQpRSUdFG6DWKvj2Z8BsRE/M0f+3VvdSGtVq+uoRa1xTlEB
         EwbJuVHdKGx5+EL5uYgzB+rsm0uli15jiKg8kwADGZCKhscTTsdsVIPejWaSrF74diUw
         WlahaK0Ey9Gx2wRfspO+RJVufno6CFRP7fqMkecxs3CrfkMjXIjxviuzmSvBPKCn8/6l
         gaww==
X-Forwarded-Encrypted: i=1; AL+hErGMtrT+x/l9M7kqgeYCiK74zZfmqW3NssWRo1G4k0A3pHNLdY3LfQ3PBX6QhSiL5kJfotZjGzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCNxbXotEvOH1suneQo9jboE9m+p4KPTcJTXjYwWKfe+CPikNx
	trlQubRBb3VrTUu+GOzWc0iQqzLzGdJVyL7S4Lg9bX3C8CHFb5Hw5xJLl3Y37M+PB3IlF/0PCGg
	gsvLOjVrq5kfdshBCgOTlfTpsHpkZQCDITI+jewav
X-Gm-Gg: AZFdTZdRPEtepBfxRXJ0/Ewybpi4ZXuXZnV+G4rApFKqcxaGnV/12QZsgdm9qEKOIqm
	GTq1yz+EfCvDECmJESVTw4Cd1Ai3o/T0H0BFGpjUHAYXQbBbvitjdLTiO3f0LQJ29oAjJ8blI1Q
	AaA3hL3pGUGV8XXa8C5P9jj49keYigY8OyiK/XVLKpnBJIJqmZ2bwnd7dT69atcbDuAKYutWs3J
	xiwsqOz0wObSfmEwPs5rQ2JEF4IGwkM/IRO8jj6Vd8lYez4Z0MII0JhHjNg+Z5PYWGqPLsD4742
	SrrZ8Ub5QPZip48hzAVx7VSBRIi1HRB+fmQIg3coVSd0npOcc2QrGHbtVP4o5b0RXCByEkKDVjG
	bSPNq5LGmsaHFw5RKVFrVcn1so813VRgs1ER7lS81/7GxH1EZv4ay/vSAgy0R/AMNQkgwchwxnD
	017ZTQ2GX9B4B36HxwKN9L52tUH2HgvYfEFpJ7EdSSRT0EWp7+8Nfyux/Wn3X1+eGU078RSA==
X-Received: by 2002:aa7:d811:0:b0:6bd:2ed4:d0f2 with SMTP id
 4fb4d7f45d1cf-6c1a4c86b9bmr1338a12.24.1796936236802; Thu, 10 Dec 2026
 12:57:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207082349.1017115-1-chenguang.zhao@linux.dev>
In-Reply-To: <20261207082349.1017115-1-chenguang.zhao@linux.dev>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:57:05 -0800
X-Gm-Features: Aa3M54rxYOBZXiehJzVXyhsSQdbSI6KH9dqAC63TnSOH4LWP8cM3RuFAMVYOz9Y
Message-ID: <CAHS8izOGeMxXGp3iZOLOM5NcubZN6S55mM_HvbrCR1vW5rJj1Q@mail.gmail.com>
Subject: Re: [PATCH net-next v2] netdevsim: add debugfs knobs to fail
 net-shaper ops
To: Chenguang Zhao <chenguang.zhao@linux.dev>
Cc: kuba@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, pabeni@redhat.com, shuah@kernel.org, 
	netdev@vger.kernel.org, Chenguang Zhao <zhaochenguang@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 16:23:49 +0800, Chenguang Zhao wrote:
> fail_shaper_set and fail_shaper_group exercise rollback. On failure
> the core drops the tentative insert and the published hierarchy stays
> as it was. The group() issued while deleting a node takes this path
> too.

Minor observation: none of the 4 new tests in shaper.py actually arms
fail_shaper_group during nl_shaper.delete(node), so the rollback path
inside net_shaper_pre_del_node() -> __net_shaper_group() isn't directly
exercised yet. Adding a quick subcase for that would match the commit
message nicely.

> +     if (nsim_dev_port_is_pf(nsim_dev_port)) {
> +             debugfs_create_bool("fail_shaper_set", 0600, nsim_dev_port->ddir,
> +                                 &ns->fail_shaper_set);
> +             debugfs_create_bool("fail_shaper_del", 0600, nsim_dev_port->ddir,
> +                                 &ns->fail_shaper_del);

Nit: NIPA checkpatch flags those two lines as 81 columns (and
linux-kselftest@vger.kernel.org wasn't CC'd for the shaper.py change).

> +    # Clearing the knob lets a retry remove the node the failed delete left.
> +    _write_shaper_fail_knob(knob, False)
> +    nl_shaper.delete({'ifindex': cfg.ifindex,
> +                      'handle': {'scope': 'node', 'id': node_id}})

Interesting core quirk this exposes (pre-existing in net/shaper/shaper.c,
not a bug in your patch): after the first delete fails at ops->delete(),
net_shaper_pre_del_node() has reparented queue 0 to netdev, but AFAICT
shaper->leaves on the node is never decremented/zeroed. So this retry
sees shaper->leaves == 1, re-enters net_shaper_pre_del_node(), finds 0
matching leaves, and ends up calling ops->group() with leaves_count == 0
(which happens to pass on netdevsim since nsim_shaper_group() ignores
leaves_count). Worth keeping in mind for the shaper core.

Otherwise v2 addressed the v1 feedback cleanly (the debugfs removal
before free_netdev() in nsim_destroy() and LIFO defer() ordering in
shaper.py both look right). Looks good to me!
