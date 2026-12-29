Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798514062;
	b=1TZplXrU8r0KI/buoPMK62RSNIsaTi4KnvoKoQSNF1xjMo+s/L1LWtu2scmxM6zBJRMc
	 JNYJF5p/fApaToo6jLpdbtVFS8x3VS7LS0nPXFQpyXmyr0yNLlqqdUWhhv9C12l9ExnC3
	 0ilcfWKD6dRfKs9umrmOZB4UuOHDTBprVXR8f37FCN1NHaHUftDpxtgZQwiF/8uR9QvNg
	 CWKZLzjfbL25TudMFoEyiAbHr6d2dXcwtS5LZ12VevSJPmY3VuHg1HrS7QLV7SecqeIsu
	 w0dxPNWbgWPTs8VWvO5r+m7fwy24bLfNpEljT4fT2lf8ro/xbG/IurhcHq+6XehMmow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P/9N/qL14WeRGm083fCXto/3HiX+tzF7qbSItP/4plo=;
	b=a74Bej9QRskui3tQgZz4l1VMZcpifrs74efh4XVzLv2IXW28kluwIXM9s5X3+OvWQpcP
	 SXGzJkYCCj01F/CkSV5mShc2rjMsmO7x6XSO8nHC2woxyFsV4x1DAA/2C2k0bzZMgwuOa
	 6m16x20f0HRMPlN5arqAbw25YtQT91yfTXj7wnRYmERv6EH+Fi18B639mXm3pcBh5Mb4I
	 8mFiviJvPndgTo2T/KEZfxaBVP6BteN2Ko/AKHu9hTkVbPyLW+QsuMTruo1CCeUUycfJ+
	 WLTNf0215zjpYWrhs8k1EcmvSs8lLNMhLXwxqMBQOiWE6k0F5AcUtRonkKu8o2mt8/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFqeEGnU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD87C606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD87C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFqeEGnU
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-682574db753so1915480d50.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:14:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798514061; cv=none;
        d=google.com; s=arc-20260327;
        b=DJa7eX6U9i6RMyviroI5TIO2WSNGpvkNvDu6cFCKQJgt07AhM3jHsXeHSHg9lUfo+c
         TgK1nRysreHoLbFJRdy7EmRvoWT2RKjVqv2J9jFIt7MB39dN7IBeh7cAL8ipWFfk+8SN
         XPEZj5tQnZR7yM9gi/ZLiAInPcdufZ8IBEIl94BpAyz/w9aEm3wXNpuRL+XJuQ98t/aF
         2I8uVqbyiQX7nyoPd7JPTONDZTLjdHZRGG5qQq3eUO1gWwi3HnmHBhKA1NgyTjW7rBYv
         rfPpX4H/XcXB7QdGw/BrN/5AelPac+MNjaUGhY5f3wTtiEaqQclben0mkjK7J01APu0q
         yaxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P/9N/qL14WeRGm083fCXto/3HiX+tzF7qbSItP/4plo=;
        fh=zaSz+UDKe77gxRdaOQxTAL+mgrDJzsCLWKPAdWA4GNc=;
        b=EUnMDelCNgf0prT0vUYGXhHoXoylhCYAe+vVW/CHs2rWymj+Au0OUI73iP6u9oNg1M
         Eg7n0Ojj4x6MipghD++r+GcNJ2d0Fjfzlq2M26qJNtdo7x23EFSISPnKka+cgjAJHTCo
         8To3ODTMbPRbwmE8/Zy1sNkwh5fHK/SoaIs0G44mZxFplv8eKNEGVCOig22peCQ1msQ9
         9rChXrctfwbnj7fKFtZdWPo5fr/WL8Mr2dpfuwb0SsbUMRBg3OQxtlgHicDhe95NNvPv
         2ERg5iNDt3Neeih3J6SA4TByz/yRB+uklAUiDppoZJ/q3ep6z0lNGkRfNtODpksaAaYK
         vunQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798514061; x=1799118861; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P/9N/qL14WeRGm083fCXto/3HiX+tzF7qbSItP/4plo=;
        b=aFqeEGnUlYnzdlTHTTQ5Us+uWbrN+O7s3ncu8Ps5NgEbC4xrntKdt/5LHyoG/M9XyW
         qzi/fd7ie2BcRDdWZCe/2yOBGZlGTDhaD69k2v3StuOK/8rQIG0EDxfsQ7/Qsd1au2zR
         YgdWbCymYcQ0Or50HKVDOW0YuksGnYtzkWB5+1lsvbYDY9SMfQGc8kZjRTyRU9s4KHBg
         Q/SN44SqKnY8soe4HHfEvS80p9a5hf3fva86ywfMyqNxg20eBnlq8c+GePKNomaVnLYG
         WTcOv7Kx078p3PaB7yFb4ifD+1z7gWULTOBZgGk3VRXWUb2QBTPuOs4q6Itx2/hEgTW7
         LDeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798514061; x=1799118861;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P/9N/qL14WeRGm083fCXto/3HiX+tzF7qbSItP/4plo=;
        b=PEA2ZcQ+gEgbTzQgabU/EG1giT5O3/kC6i1TQJTH/fT+LlE5M9JfUxyQ/x/AuAigT/
         EBjUx73ta7jeAKdx+yd8bpcI5lMeStmeV1PTADsG3V5QPTFI946adFq/2B48N9zSn85k
         oCzeTGTlC1tig4sKbrlbbg/1wtNydciyxwa58VCCj4SPz1Wv9TaG5KjL0jxVlGVs8GwW
         R6n4nEpHWEh+jjRKo90oPVHneGt8qrgtaiBTUiPEhuW2CrwOXAQ/v/6AZxElkKFsmlz9
         Iyj/4s4ocVAdEAoAhsp5EoJI71qS7BvdBq6kd8yvQPICHVGbor04I96YzMujylI+5leP
         WKSw==
X-Forwarded-Encrypted: i=1; AL+hErFqGn7hYu8ZuKMOLawyGEqeC6x9zlqFCgbOzr149y3vK0tEzQJ1/YC6JUnAArUqp3dCp09ACxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc6eEPYINIKQMZ2MNefWLPWGwDGMDxuUeYgC2XnTOd4zxsX9Ih
	d5xhBgxiWO09/VCWPhuVtZrxTcmICdo/aq1P6GeTP/hH44xnuj/sGAjVF7axVjhKFXbhBwS1wyq
	8AkHLspA9QqEMbDPNMsH3besgGNNmtW0=
X-Gm-Gg: AZFdTZfo+AKcYl43/IXptQxfzywLgKMAi4NdB6of84HyWPnVoaGdnFf+ZesYjAjCvcV
	3zGWlqqeyoEdcGa4an3ZCRq0kIUaqlmLNkduq8Xdj+s2aESLPSvxRtDgsOxFjghhBGjajTCuJEQ
	Ad6RvSkemU22DEyYrTX4be+p31ZkVqS5he7O/GnmSIKSlr9P/wrFCrox6GRqUxOtpR+AUl+VNRr
	ar07bbyF6cOV42EKempTeEwYVXJcv/vNFB/hUh1stKd/Z9vqTpdXYy7EAjzMzH6yJHY7EU/AJbM
	lPzw4vK3W99tYR/RoT+6MpJBKI8a4vF+ov0aTYiczv3VQ6PFDgZZh26ePfy+AZ/tLrYCQp5ab+O
	nEkkpiaDrA5OPTQXWuF/vnpaC7QEeuf8dBGhJBnrU397x/hrfhOmhzauNqp+i6S4gNwHpaUct/H
	vFTivWDIn4LiQMxMw=
X-Received: by 2002:a05:690e:458f:10b0:682:db7:894f with SMTP id
 956f58d0204a3-6820eaffaf0mr4537943d50.11.1798514060799; Mon, 28 Dec 2026
 19:14:20 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227034717.634666-1-koralilgun@gmail.com>
In-Reply-To: <20261227034717.634666-1-koralilgun@gmail.com>
From: koral ilgun <koralilgun@gmail.com>
Date: Tue, 29 Dec 2026 16:14:09 +1300
X-Gm-Features: Aa3M54pGCjeW5rCAcg9_mM9DG-2Ha-PHK1e0MCRp5jOFG2m7JY5t98K4wKwwJG8
Message-ID: <CAJaexpgAUk2rEw63rL2myi07TbRuP7GpwbKBzc29eiwQh9Bmmw@mail.gmail.com>
Subject: Re: [PATCH net] net: mscc: ocelot: allow a VLAN filtering change on a
 port with a PVID
To: Vladimir Oltean <vladimir.oltean@nxp.com>, UNGLinuxDriver@microchip.com, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, netdev@vger.kernel.org, 
	Koral Ilgun <koral.ilgun@adtran.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 4:47=E2=80=AFPM Koral Ilgun <koralilgun@gmail.com> =
wrote:
> ocelot_port_vlan_filtering() returns -EBUSY while a VCAP IS1 filter of
> the port replaces the VID, because a "tc ... action vlan modify" rule
> works only on a VLAN-aware port. Since the commit in the Fixes tag,
> ocelot_update_vlan_reclassify_rule() adds such a filter itself for each
> VLAN-aware port with a PVID, and deletes it when the port becomes
> VLAN-unaware. The test also counts that filter, so a VLAN-aware port
> with a PVID cannot become VLAN-unaware:

This one was not reproduced or tested on hardware either, like the LAG
series. I am holding it until someone with a VSC7514 board can run it.
Vladimir, if you can test it, or know who can, that would help.

pw-bot: changes-requested
