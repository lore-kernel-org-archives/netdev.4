Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885558;
	b=inpY39iOV0qF9yuHfSuQVTe2vgA5YeeyTZFY2WX2xx6UFpkTnKSVHTAkfV/CDncO/U3i
	 7a8K/MKDwq43DTstSIIY8gz6pveVlldLCIu80e45lhRFE0jLW+qthq8LRdWFEn5msxloi
	 gDUm0aHe/MbRML9fkWAqwmfvgjNgBXkvVeAw06g/8O28BrchcjcRMRdUpNE+NX7bXmsnh
	 l66WkTQpJzO0RFVlWo55oLafrezn4zQpty1T5X9yrizWYQL8fD3kox1PADLncDpkAnyFu
	 WflL3aYzWtX1CnHc8YmxLyTJQPzX/PXjPozxSZXrmpDTOGd8j04kT5Ehi5RqNjTfmew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IG6AE0IO5XTm8eF8iraFXJnZz8WZMQP8DUdOYJnUgnQ=;
	b=e618/GlaIs4sWsmHtfaD2Fk+kfWpF6njXagNa3Aek0FpyPZzrgM+gM/W74HOXqVWcLt+
	 RndGm/npdQNFGT4nltK2NUy2INUQJT6v3uLeTGS3qiOpawWOf1GKTqD6zQSnkEtCevB5x
	 71Q4nacyKLR3EvE/Uruz6dqnhq3P40tW6ykXxfg8sVJSg6U67UwNidjR2U0fNeNMY6TTQ
	 iGO35/5icYG17qgos4FsFEzVQhEgyFN3NLipuSpcteHy/5H6uicJDNyZwQmGnbyfu8zhS
	 ubNKRqx3WNYVh/NWUZuL8TmmyBqY1j1e8XD4jJjHEvjQg5Lr8dTe/mXeH78Rnalic2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlC9hwcj;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C04606A685
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 10:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C04606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlC9hwcj
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so83000095e9.2
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 02:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798885556; x=1799490356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IG6AE0IO5XTm8eF8iraFXJnZz8WZMQP8DUdOYJnUgnQ=;
        b=WlC9hwcjowUtVZ3iPZ+/E5zuMMsjcEHYLxYAzXTO1dG5yBpk8F/Vm+ry4Rh+tB9ivS
         7Ua1VRSWVp8vJbWzxcCUs4+ZbgAaBPoD3WBC9GbZZ3i20Rq+BGh9XXTVCWR5Mpm99kQi
         oiAE3Bh7OiVJWdTgtymVNSGuUG8I7BeJMP3raErtOD/Wi01SDsy3uuff9fQkU00/BJhe
         5RCaR38+zK64Kq4im+l5XJm/5FSO7GhYiJy2Qmd0dryXdAB6/QrnawzqlHP/CwabTGf7
         oA+lCj+3y3Si8UXSIX+FpljTEH5kdxN24D0jjIm+FesFQR6bMVi/SNznPc8vEnfM2oc5
         XgVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798885556; x=1799490356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IG6AE0IO5XTm8eF8iraFXJnZz8WZMQP8DUdOYJnUgnQ=;
        b=UvVE01WfPB9njacu+OdG8M9mHvOErF8OVjXnnlkqMQFcTyBh2BlAC80AF/EKNDtcbK
         mf8Dwa3pWylMuiWvdnj8JnoPM77IRVdupSBaPF4C2rZNkSj5qjI8M+Rf9/s3NS+zkNRg
         zvC4oygNA3J4ZY8DxWp4nWcWFYbxZ0qNKKDFsWXOlXHBXDn3xn3Gp82IJorxN1ZosFQe
         BajpuqVGum+dWx8RIf1idaIMxg/VCJEUbFN1cIpuC3UU1cTwTTKL/iEmTN0iWvzyAOu4
         dVl6Zqr7lkZSyRBg0kKaShgLnNUvtGwcK5cE3wL58xegg8AhM6f3D7aEaHIDLBhezMgo
         4Irg==
X-Forwarded-Encrypted: i=1; AL+hErGFEV7LpArP5MVEv7CafV14Lk5exGiMIF536+JZY3oEd+fVybGQTlaErriglgG6cyxhjr4/DB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+/fC4HAXN87FMuYj2kS5SGDeycX3nu2tP8K7JQVLvyBAp8Du2
	QTgq83HCdsDigC2nnDKQdqM/zHkbBZV+PIh/poQb4uFCJnz32klkzEfy
X-Gm-Gg: AZFdTZfxDsyt9GOsHAwC65iLY0guI5HCnE1Xd34x66iQoGSN7zQ1OA+RSBrs1WBMMlf
	nNYhNjCDKXlN/aLjL9U8+V6FuMI9MSIxzFYexgaZ20aAf5DlZwHjIKc6t8owi9XvAMdBeZA3rVr
	+OcMFfRz/746yCOQlL4jrBEJod2gq+xWLop351ERCKzG0tdn2CiY7KbJC+FhMQp+JIsjApxE/qt
	HUhxuwxRDZwkgAvi3p66WPAikq6vsrFceDkw6JPV1nqOwCBvjrOypVXE0dlYQm28crMP20ZI+JU
	HnWXXCPvB8Rtiq8Q2rqtH6iBZUWa7sgnKSQqkw2eSPUa1pIf5Tng7wcfuYFnDf3BvbtvLujN5+T
	YR5pJb2hdD4gu+ErDzFVoyPwGYWE48f5Hij/iEIvcPnldA7K3m1ZevaT4G1yH8VEGr/gAN0yQFj
	HErFG8f43/y40y/tHvcbNi/dxGQ/JRWa1XoAWP2XssLmX149NgCn42vzKtCR4RgY6v3FSLTB6DE
	tkUXu7igAi1rkvf97gJF8W5pFv5EwMDbxkBerKOkNjyjuRJOITgYgNUCwueNN1c8pGVZxbwPD2o
	fmKqzn5Y161Dcp0XMtSLXWd4GO+ofEnajOt7bbhewFUWnKEwWKUWX/O/sgd+jk4EftmC2ky9nxR
	0sj8Y
X-Received: by 2002:a05:600c:4688:b0:4bd:b775:74f7 with SMTP id 5b1f17b1804b1-4bdcf8b94ecmr556665635e9.5.1798885556120;
        Sat, 02 Jan 2027 02:25:56 -0800 (PST)
Received: from localhost (83-131-181-150.adsl.net.t-com.hr. [83.131.181.150])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1128393645e9.9.2027.01.02.02.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:25:55 -0800 (PST)
From: Dmitry Sinyavin <sinyavin@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Jakub Kicinski <kuba@kernel.org>,
	Hongyan Xu <getshell@seu.edu.cn>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Andy Gross <agross@codeaurora.org>,
	Stephan Gerhold <stephan@gerhold.net>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	dmaengine@vger.kernel.org,
	netdev@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] net: wwan: qcom_bam_dmux: Don't resubmit RX buffers during power off
Date: Sat,  2 Jan 2027 11:25:55 +0100
Message-ID: <20270102102555.797795-1-sinyavin@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230174350.2788224-1-kuba@kernel.org>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com> <20261222-wwan-fix-remove-abba-v1-3-b46ee0968956@oss.qualcomm.com> <20261230174350.2788224-1-kuba@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Loic,

I've been working on BAM-DMUX packet accounting and independently ran
into some of the lifetime issues discussed here.

I have local patches for deferred TX error handling, netdev registration
work during removal, and TX runtime PM reference balancing on removal.
I've tested them on an MDM9607-based ZTE MF283V, together with a
device_synchronize implementation equivalent to patch 2/3.

I'd be happy to test patches 2/3 and 3/3 on this hardware.

Are you planning to address the remaining removal issues in your next
revision? I'd like to avoid duplicating work.

I also plan to submit the deferred TX error handling fix separately, as
it affects normal operation when runtime resume or DMA descriptor
preparation fails.

Thanks,
Dmitry
