Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072916;
	b=lxjM7lpSYvqkgiBXDLU/aDjqKtWrR8K/LZ2zJkvSs8pmw+PmfB9j3B9LfPsv8Frl2EHJ
	 fh6eIfF47tb1iUtGEsGsX7tTTNbvUR4tJGcHn8o28+o0GkEw3jX2EjFvLlt4mnwnnSFwv
	 Q2IhnvOjxB4G+cM5VlHQ15pVA0eChsbE0rA1yb1u4a9Xcr+ac3AXFZ7UINeTkaB6gLK1V
	 olQfvijvUjk4xXUj4aZBj/b2ikwL6v9FEbh0a1VcpBWo/ujwKoC24p03EqPczzUWTQRzz
	 uJKa83IQDxC84IXgz2lZXY0QswhaOWccku+6BWgs5O8vflIh+ly/as3dYu/QMzIk5YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4xobPnVIguGxk56yvn2UmIY9ugUpkjBjOWTjdi1xeA8=;
	b=OR/ptr4wk/HVQEcddtrhNOJbgBHrDNaqNesGPndciOp/PuQfxIEhvKVDBrqCtNg0ARpK
	 eFCqmX1WlxM5oEq09q2qv+oF7uAtCxYfikUCj4vLee5SYpozPAa+mClea8Ad6qGosaUDp
	 W2y0qErLrdwlpSejTJi9nUG0wU7dhHShGqc+SlIjuNxJy+vFbxjGPCP4VGR3Q9NUAOTt6
	 IORkcZKxJgOS5NVbruIK1sWxm3Thxddv1wkNPE/X6htvnSToHCAnMIVwxaCRXGxE/+kWc
	 roocpw2Acy2hzAykXwgnObXe52fw5fuxwAm4XrdjMZ0ln27EEssWzQ103997w+OHUUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXdkCXsT;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1401A606A682
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 10:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1401A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXdkCXsT
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso1239867a12.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072915; x=1797677715; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4xobPnVIguGxk56yvn2UmIY9ugUpkjBjOWTjdi1xeA8=;
        b=DXdkCXsTjYaIQY4JMYHLkUHG0byIqlu+P6Zq7Fvwq/SG0gGOIcWseGheb7JZRRtG5P
         FX+OMmKkQ4ROYTUH0xaZ8Jkck+1o4Spgtab9BUceJ/HpO5W9aoHa8m17dc2aJ7oLoh8W
         UL5tX++Ej6eUQWr8PzfYQHeXVpWzVndJxo7koowt6AGY6ps6BKV/9qK4uDuaH23Su04d
         za4YtU2129vsVZgUHbJunrPowbliL8Mszr5w8eyyfzbEold6QMXTkseAlEvDuVQA8pST
         NvVX23DefENKsYNYWPokkv24wyw9S05I2ANngIITJucauUy4/JLKFMtfwkmzJeYMiYeF
         c5Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072915; x=1797677715;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xobPnVIguGxk56yvn2UmIY9ugUpkjBjOWTjdi1xeA8=;
        b=NYSlgGlnR8caALLIR8a7nq0eHY5GXxlIL5oLKc7nEeSiOMe1acdB3aNoqsXkdWSV2L
         NMOVPmkbTFTf+4sUlUXFzRIfVecu90xrRTBX75CvzAkhY4UeIsmc663/4rp3OVU/rJiW
         q3+PiYC+KghvnQFL3MaelCWzBMSvGZY9IAiicTsrWtfrKlIAsDYoh83AGKAvB+Tz1Ngu
         mAD5HmwRtEaxfNLVDXYIk19Y4tqGEusWmSoMB3w3OMn6m7Dan0fw4DjWIuOCje9XlU/y
         ZHZqN0lT1JBCx3dw7Xdv+e+y6jEpNOceyjfD6HiUD0uIkZ0AiX3AOxBDsow8XPaFXgY5
         +pdw==
X-Gm-Message-State: APuU4Z8+WBj1aW3UpvjYSJqa7dDM4BnhIjWJkp9vIhwFxns4JeQH5nRq
	9Q+h2FEyhe3INhz5tIpfaCBcZXJd7+QiEk00AAEHLCmlzU+Kp6InN0k09Yts6A==
X-Gm-Gg: AZFdTZfcF0e316SDGzlj2GEGM8oZKbciNTzh7Y1dirNdlijMf5gSoQ0wJWsnjFuZLqg
	8IwvF1vczd6uxRiU8BCgC3qhMgqdLm2s0K616c9wZMvhiSd24wnMDIdCxOFWPkQyyAHc+vyuOAS
	/7WBf+Ca4p9M78b9Ke8/08xRvTWujH//w/HaBTobgAICEDhGO31LIRgGzfgwd02T6SxygGeQE7F
	7se/voxsimdEKN7P7aiX9QBXsoSzn9Xh0F62kEwa3pX22baNB9Ji3KdybA5GSZV/oSssvr6BZTh
	3bEVG9pRgbKFB2QSTYSGPiuM3Hj0C6J3O1MpPLBlkkGsVe7/4TssQBKnbMWl/kmhuIKSjYmClDM
	1/MibKYO8hAMNKo8znQMzXEdev2os8F6vE5nB1TdFKKrqTEqCC7dCwkLuXakk06Z2UNlWkzu8eC
	Qj1XFLYuAv6IwjgTXfWmbJdcrwwEPpAGDmirz0gLU5svM65npiiUOImmQZR1ZRZ6inXdmXy3Y9Y
	TcJvDXceYVe+Yf/FCJutYbQMK3GP0W7z3dFlhpIyrqEDDpduv0yM6gGoD3jVkoHkt4Y4DruzCC4
	Gfi3KDS48/XZpptVIw3te5ybd3E0BaYoBF4MG/mhVYh2WQK3o8h4k+sowm05ag==
X-Received: by 2002:a05:6a20:7f8e:b0:414:a197:5709 with SMTP id adf61e73a8af0-4234190ad68mr515496637.45.1797072915457;
        Sat, 12 Dec 2026 02:55:15 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c708d7sm3136917a12.12.2026.12.12.02.55.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:55:15 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net v3] i40e: report 1000BASE_T_OPTICAL PHYs as
 1000baseT copper ports
Date: Sat, 12 Dec 2026 10:55:10 +0000
Message-ID: <179707291049.2574063.406508289232208682@gmail.com>
In-Reply-To: <179706084372.2541082.1987419293392896213@gmail.com>
References: <179706084372.2541082.1987419293392896213@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code:
  i40e_get_settings_link_up() reports I40E_PHY_TYPE_1000BASE_T_OPTICAL
  as 1000baseT_Full, but i40e_phy_type_to_ethtool() lists it under
  1000baseX_Full, so the intersection drops the 1G mode, and
  i40e_get_media_type() returns I40E_MEDIA_TYPE_UNKNOWN for it.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only. Hitting it needs
  firmware that reports the 1000BASE_T_OPTICAL PHY type.

- Testing: compile-tested only (x86_64, W=1). It was not tested on
  real hardware.

Thanks,
Alex
