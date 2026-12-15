Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363648;
	b=MmNN89gTZXIGL8OQIuyRxIIALaVQvjJXZYq8wxMnbci+aNOLzA9twcNrZZI0o+oM5sqV
	 rb2If789DfbOt/YWMnUhhW8+q1XokHftx5d7Fc8PBse814MnmbfNpJrOrs5CiCGy3Bf53
	 j6I5n2v28Tpd3iAX8icUW9M+k+xjFCJrlFiq/iIj8OiHeofyPyaaglmPi2r6XyDHN8VE7
	 iy7wkxbp2OQkBfW8xEi+daeDC8A4kDUCFy5klvPv1KCknsipSKLcNmlxrMZy7BQY4qGxl
	 PbvMEJFobbxU6LHJuooZ8qvz4lWgCtj+PQFTp90zS0IOmzSmBHSCrjaNW0PZbml282A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AM5l1GL010fgb2xAIfxPfxPbxOWH6HMyS3ESQKi9QKY=;
	b=yJSGgyqO/J13Qp4A59WOQW+a4/rDhsAEzD210qJWFdTIREAqgyhypjmsVmEP6g8lYRwn
	 HyhNeDEvO2bp04kaDFac/3mNbAZyR+XasKAQifwKtM+HqAnI4MIbaCbh67SnrCUBujBLP
	 1vIyoC36KPgZpHhZHIITP8G85o/uBaSSCExXRv9Fkfewh3AuuNLnEwH74aEUfx0B5BIgQ
	 xd9wHbPou7S+M48zbPCnc/wgEZRvVI3wOozoFYQpu6eup8M67MthX9/xwSzoNEZ1qwxb8
	 D4qhNMzH/AlD4UDU9DDP9bk7qQxqACWffQfH4BVOXJp1FfolB0nIzOZh6vg34FX0rCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b="MOYhy+H/";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D8A5606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D8A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=MOYhy+H/
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so688249b3a.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797363647; x=1797968447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AM5l1GL010fgb2xAIfxPfxPbxOWH6HMyS3ESQKi9QKY=;
        b=MOYhy+H/S+rxnlxliupBbO1SQ/OfLqmjuAd+j8SPasL+YklBgwd06RoCKUSlVh5QWR
         NSg1UqK/Lpv/5mXoXU3RBGDrWxqR4K6GnQPTDadqpsJ/rFh4w++Uq05N0Zkt0Br+UzzV
         A8IhC+9A7pdxRr50WagpjWE6BXCl6IBo8OFX5nnp25ZPd+kH7AFkR2CDAARxeeaO8X9X
         dhbQp8fCWlN5RVuhlh6wuO1J8yDRRPbVd+Ex3bIF70fZL0sjH/6RJhtMcgn2ZVgTiHCE
         7Jrhf4udxUKe5M//8IJnzisUt6GjDyWwQkjIsolhrJO0sgWgj23f0PuFX7BAZysiMUX1
         BtfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363647; x=1797968447;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AM5l1GL010fgb2xAIfxPfxPbxOWH6HMyS3ESQKi9QKY=;
        b=K2SVCEHhx3ZYbOKKeFIMM3xnHhfEosGr6wi1XnrPVa27DFzcejkx7Kwr0BQKEgLs8S
         aTZx4PQotqV3EPbWPPXdA2hG2WM+LlmdDEG7tuNPh7jzYjq9CYfuH6FeizTt5R49h7vk
         OIyIr7BseyWpxBNeuGQycyfP+HwLQlDSNmfW6t6udCtx7ef1D9xc+6xst7OKuKwL1FPP
         7cSBVdJRxDR/GXxFvTrOAFnJyp7ieId7LOZAVs4NOZdbl+hr8dLvAK9NYHgMgcEKWsRo
         VRy4erqljQRcgUZz3VAOtbw5dvrTnAf7lHy/IPv2ke6bdkxoU4UEa6jyW2oQ/wryhMEK
         CGjA==
X-Gm-Message-State: AB4q+uGNS1nhPxUp1rAqkeAt1nStINzP3YNsw7cnojhELjb0nVvaJowH
	O9e5JfMdrs01w5O660tx0RiePiMeb4G4kJS5FPcDWuTJmjbvqUtUiURsHaEoyaL/wvoG
X-Gm-Gg: AZFdTZcZNlC8hTCKOMycp9JF08IhdQVlwAwKvzX/qn7MpibUgrQ1C5T3sYORtAYkvLM
	RBhvvgRHha7Cwd+eeTq6z9YNhUjb/n7gieQjX9sZ1s3bBA/KfHMlCPAxE/TWf5JYNSgcQYufIKu
	ZBnBp5GGm+be1l9ywgxZ/4YsfSPwIfoZ2mOtoq7kHpIaT1rc/Gu/129LcCwhUDLUgik3lv1Hg/X
	3ny5nU+sWl5nUKKuLZn7IpGLceHwj7Qmt4UnQSJdTdAzPNg46/Xo2YAXW27zkYjtxFTNSQ8w0/V
	d/XDDKWQZML1WfvkGV89TBYWhxX4L+Q8Olo0T9W/xVjxFBO3kXG39g1VyadFzuK/DP1G7JSIFwT
	RUFGOvnkqT5olinsGGFcwtQ0ZrK5VF2PacJewDD9Mv5GPOQmB8WFYWGXKNAfzhWLC9uY03CiH4+
	BgAmmPNHz4zLV5rUUOfA5xO36AyM6SZcjwNlZMRnxpS4PEV2yOM+uEt8iVWP/N8TyPHMjeAmB4r
	SJ8PI1PqnaRpuKXjlpAG7Ey+jS+C4IHWzXal0GtGfpVmcshz/b+8YvHZHD/CmOS8h5UAiqRFd/4
	IGomA4MvzA2FpZipnYQQeoX0IeCe/w3AeRDYM9yo+U3mfvaWD/8wPn0gHib8ALoj2nV5LK8Vhp7
	5PwnGMznyFmbxr/EphfKw/GyjEdwMEzsGSZvAxuxDmCSkCr5c5LPKbBKHRy1Onzf8DGOaDfiVAX
	1dFG9CJoucTZU=
X-Received: by 2002:a17:90b:4a43:b0:3b3:b417:607e with SMTP id 98e67ed59e1d1-3b945f1b115mr432945a91.44.1797363646759;
        Tue, 15 Dec 2026 11:40:46 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e39sm26424835ad.23.2026.12.15.11.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:40:46 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org
Subject: Re: [PATCH net-next] net: validate interface names before requesting modules in dev_load()
Date: Wed, 16 Dec 2026 04:39:55 +0900
Message-ID: <179736359547.694130.9166008261746274632@ikotaslabs.com>
In-Reply-To: <179715243683.3136.10765515966135469420@kernel.org>
References: <179706591595.3321089.17649596030946817700.dev-load@ikotaslabs.com> <179715243683.3136.10765515966135469420@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

> If /x.ko or /netdev-x.ko exists, would modprobe load it as a file
> instead of resolving the name as a module or alias?

No. I checked insmod() in tools/modprobe.c of kmod 34.2 and
module_new_from_any() in upstream commit 10e8668512e3. Both treat an
argument as a file only when it starts with '/' or './'; otherwise they
use kmod_module_new_from_lookup() for name/alias lookup, and file
existence alone does not change that.

I also tested both implementations in an isolated root with cwd set to
'/' and real files present, using "modprobe -n -v -C /dev/null --" as a
dry run (no modules were loaded). "x.ko" and "netdev-x.ko" reported not
found via name lookup, while "./x.ko" and "/x.ko" printed insmod with
the path. Compressed formats took the same branch.

> Should dev_load() also reject names that end in a kmod module extension?
> Or should it stop passing the bare, unprefixed name to modprobe?

No. "x.ko" is a valid interface name, so there is no reason to reject
names by extension, and for a respin the plan is to keep the existing
fallback as is. dev_valid_name() already rejects '/'.

> After this change, a privileged caller with a missing interface also
> gets no module request when dev_valid_name() fails. Could the kernel-doc
> mention this condition and the reason for it?

Yes, that makes sense. For a respin, the plan is to update the
kernel-doc to note the dev_valid_name() condition and why paths are not
passed; I have already made that edit locally.

pw-bot: cr
