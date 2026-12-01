Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146688;
	b=5ae3NniOD+ghWT6BFiiFwGmSHFUxxU1qBWUgbFhvCGR2pMa5v7vTrd35nTr2ipOnSIo0
	 rHe6otWyAO620M2fST/LYSqRxbY91r8uVTb8IOXoIlY4OeTypUY8AZvUfbObPkwZGyot7
	 xIia3lAMWBSgWvWaUBYbnb+jqAH702E20AlU/8MMqQXgOQAscXEVNd/z4Zzk8YJkYfuR7
	 qL87S9RraNKudNfYti07z9ttF3TCMCvpw8qMJ43bsUQv5nGVQujW5eUowfstvVGnJcNtC
	 Nssh+VnIWe40r7q9kR8YdklIwE7nR127yptqsx/nuoqASR+Nc399Gq37XHNmE3mRuaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sU3THwXabV/sK5uejzKaQE06ZwTawv5Emcqixp3jIsA=;
	b=K30UNREReJg2l4xEYUoPL+Pmc+7pJLzM45JUcms6O/R2zCiJch8Nc1LnxkHKWDfPm9qJ
	 yqrhQbYCOj3NlayZpmK2JnnujE8HjZ+fSrGbBCzHjsrJg8pc98FJu4BIRoiJhxQ2Vsubb
	 hgLWeNMkozgGdEjHIP6ADGhgMwpP5vX6kur7jxCx1Sdsib4q1m0LR4NiQN3YuAxsiPr3j
	 xXUWISxZCZ88AssW+w1jYMw+W34Rd624OqlZNT4COfap4K9ILuE8zJNV8ouFng17i80iQ
	 lWxzqEBtl1hF7wT1Q0CvFvlHQ6phwbdjpE/l/Jow9UnOHGFsoz2bQP8hcy9rvuMToLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hrrVLD43;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41764606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 17:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41764606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hrrVLD43
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0918f9e6cso40572135ad.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 09:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796146687; x=1796751487; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sU3THwXabV/sK5uejzKaQE06ZwTawv5Emcqixp3jIsA=;
        b=hrrVLD4341QluOt0Gy5GLE9aAT7r5JPnxT/KsOn4T9fcwK4CevHQknOGtvLfudUpyf
         ykF06lWXqkGTT0LZcbZo/JpVitIIaBj7ycjIWoPNRQdRFZxL/GpWb+rg1bhwqxSSte2g
         8g/M+BcGsO8MGHARlExi3s/gecBoqzFnflkIto1LripYywOlKRhKdvAnN8akqYQhBp7u
         s/HXWdZz1lqrm2zon0nH2BvqzRtLDGRNQXWaSXeiLiHjimLsokthEQVcW7x/QzKM9GTC
         KLgLVtinUXA+q8Gso5xTybDv0BgeS0gss6a/+AhZCRoXXyjeqaxIL3ovlENw/TC3D/15
         8B2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146687; x=1796751487;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sU3THwXabV/sK5uejzKaQE06ZwTawv5Emcqixp3jIsA=;
        b=OizhNsccMS6F5Oap/kghvqjVYBNWpmwezVitG6nkpM8/WjUEbU9bhURcn/tIXa78LL
         76gALlwRvUd8oW3I9y2HIJ1B0N+L0kowV8EDxc+nnfvtA9Eae+VkMzoSMZwA8Ji1Ng9V
         dhBxrTATxhYP2Y+GyLXp5pFjWo76GdJ7nllr6CiX+PS7rj0Vm19tzfKSkwQgt6TOmLh2
         yV0R+WK+uPnPB8r3XZdcqnApDqceDQA/QgeuiKoHOXSFWTI9WCF+qUE8AJ5+kbNAIQvi
         GWMnmROHcGq47cQ8R0toq/bqTN4Pf1v6n74Nt5T49xkkQMU/HlJkPQRI6X80eLs/GgkR
         InUw==
X-Forwarded-Encrypted: i=1; AL+hErE4e/yMbroynJew4Eec1bl6xpbw6HDtuA//RZLKf1iy+stitcpVi158lS4FI6BuARfW3gsWCjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C08jnyOn7yUWoClWGqCnQjoqiV0IVWydNd7Or0ji5S4NuFL2a
	3S1PVPpZt3yh1G9NwONYEKf4rJ31lD90WobmxkmvAI7r4nrbrsSQVviH6XnfpqkB1T0TUiKwfMc
	BpduN
X-Gm-Gg: AZFdTZf6qXgPJd+pLleZ+45WykY8zEkvfIe3MasNWsJUMW9w1k7dtw/L7xYI85nFXnn
	FlA+xXivN4ILJGa9i1menVRvXAiaIsBZ7GjUJ5mFV4CcU1E3/zPjnOBe+dY3wt7AoAUz96CUTIx
	oo8/pk+u57dGsJVuhJKgq3/za5ZQdkFvu6lg6Cqs/oFlUH4ALO7sdKerRNd8IVrczZ/VPycTZIA
	O6rZwkuQj0NyKuuFTKaSd1ddTjbligqYwpgYvMWWwxyb9dyjNsjnZnHg2jBMntd8kJqa1Xxb/yC
	jjl+VVK1AfX9KATI+9i8qIV1kkY242xkNQU+m3mK21PXfFqpsXMxyOjD/q3NZGvN7MyepA30HiG
	UOvtvRoYZQlaX3L/861lG3oT/rlJ3F3k3AOJBY/NzetNp/mLPMjR8h4fYDeZsN0+7ouMhndZyW5
	Uft3hyObFJ9/SB7b106AN9HqJfQt4/CYLBb/htV67Xj3yPhTeoOqdeZpGwU8WPp5WSRzjOjY+CX
	u65JBnHgicll6E/dNH7AhD2nnvt0kVvrcy9ilJeis2nMay250CXG3i7pWK2SWJ4WtmDVuNrq6GK
	PhE4bDEa1jJE5Zna6ry1f4Y/5bINUpBHcWzT2eyFWA==
X-Received: by 2002:a17:903:19e7:b0:2e9:9a19:c54 with SMTP id d9443c01a7336-2f03f24206fmr334203555ad.50.1796146687397;
        Tue, 01 Dec 2026 09:38:07 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:47::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1542d2db2sm30393805ad.36.2026.12.01.09.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:38:06 -0800 (PST)
Date: Tue, 1 Dec 2026 09:38:05 -0800
From: Joe Damato <joe@dama.to>
To: mdshahid03@gmail.com
Cc: tariqt@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	matanb@mellanox.com, ogerlitz@mellanox.com,
	jackm@dev.mellanox.co.il, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH net] net/mlx4: fix missing error code in SR-IOV validation
Message-ID: <aw8F/cP2NGbu0/pB@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, mdshahid03@gmail.com,
	tariqt@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	matanb@mellanox.com, ogerlitz@mellanox.com,
	jackm@dev.mellanox.co.il, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
References: <20261130031453.15554-1-mdshahid03@gmail.com>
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
In-Reply-To: <20261130031453.15554-1-mdshahid03@gmail.com>

On Mon, Nov 30, 2026 at 08:44:53AM +0530, mdshahid03@gmail.com wrote:
> From: Mohammad Shahid <mdshahid03@gmail.com>
> 
> Set err to -EINVAL when SRIOV_VALID_STATE() fails in the
> non-SYS_EQS path of mlx4_load_one()
> 
> Otherwise, mlx4_load_one() may return success even though
> SR-IOV initialization failed.
> 
> Fixes: 7ae0e400cd93 ("net/mlx4_core: Flexible (asymmetric) allocation of EQs and MSI-X vectors for PF/VFs")
> Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
> ---
>  drivers/net/ethernet/mellanox/mlx4/main.c | 1 +
>  1 file changed, 1 insertion(+)

Reviewed-by: Joe Damato <joe@dama.to>
