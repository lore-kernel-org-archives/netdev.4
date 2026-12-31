Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761402;
	b=eASvyUYK3XO+NnqSMSvKEiUOmziCk6FbYZquHcCeO00piXarLAqvs1APmAd+ntTjh5nb
	 FEP64CxCCpiWf8atCOPhbdAfgrXD9lI8tYD0X34ZDSa6Pikf1VrTuAVxXYEzTKiWGHh6t
	 XsV79dCFnNpdfq3RTSxqNJNkNmlu+a9gP1yDSbKRn+zoiKS9yBWZGxKHf3ZbbVShg6ktH
	 2wj3nO+HdbUViIOFfTOTz3wzVgwIaHxcojA3idh2S5/mtE4dDt/M3R91RPJ2qKbuvAYnE
	 GZA7C/wrkG0hRwb0Rx41ApfQuEixuysLP2hCvHhhMQAerPes/KCcnVKIO7CGDCvjC4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=NoNf5z/ouGdOGP/3+UHx13noAmo14ECU1gb70HVvUgI=;
	b=MQckd33a238cj0GSRX5aEaB5t52abUzKhxgTVigzdJzcA0fshpfYE0VNdmIMiHuGIZwz
	 SbCpimhO4AoX+71KrqoQTvpOBH/APGDuciXiWwdwMQ2zhtoUWE/T2S5DoiY/lEuR8pLa/
	 sGaeeEW8rPS5J5mRifYie1kRMFZVKwyI9BcM2k5OEtAT21g52EMvAa8tB9OebENUAjXr7
	 XVpyDv9HFGd7KrPc5Edwu0b13kEE3zV4AgYJAgsy7iwFkhhh4RxFBoroB2a7FBgeXmuxs
	 sv6hcda1VpTKTM9xJu4M/CGXCWIqOGoGyDaK0Z/WNT4Mnls6XFKJw5HwaQkb9O39Y7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z80Xswtj;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F12606A6B1
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 23:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F12606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z80Xswtj
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f1540b4945so3195165f8f.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 15:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798761399; x=1799366199; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NoNf5z/ouGdOGP/3+UHx13noAmo14ECU1gb70HVvUgI=;
        b=Z80Xswtjw+tPOq+8oZYy2fcjTqNoqhgf//Xgts9b2kVTtz0bdHic1IwFxgHYotP2+C
         KdicnPIbE5Ms+leb4vbX8g9GhqHLkgX721UXYeHwk38e0Z3B+BTKsfDWodNxxR3r/lRx
         1N1FGtwBYqryTYkHb/41b3KcxBKoVzMkltNXUv2QeMopPx5wnyxmgcvbVMoSKeI8Z6eh
         7SYF6y69vOPeP3oVawzIeZPTUYma3IZ2d+bwh/5H169ztObK61dnbHKvMfmBf1fL1FjC
         Rsi2lGqbIBJhMP8zIhufIqNaaqEe3v3UWErd0hMWaZTx32Eh99FlDf18ii7Ny4g9UKtj
         CBsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798761399; x=1799366199;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NoNf5z/ouGdOGP/3+UHx13noAmo14ECU1gb70HVvUgI=;
        b=op1Gd/LjE5gZJKKLjxasF1LHBzn2nxis1BTQBpz5i8CEW2W/B1n/Xf+RHCeL/fHqQl
         fs2F89iemZyBgtnT1afNCQ5kqh5SG1xTijCqWcEkClUWbLvRQY+PrGxo4DieOl/pPOXZ
         nOsapS4WepGBjLuFZZAfXZehZv/50E2zUQAuyOwFA7TZS1jY20Z9tkbZDXWnQL73Yw5j
         iNpP56ShU5/9yxYoQZh1jEgyVz+dNfYmxYCIUXz58XieG9JnLLzxRYin0h3HennAPznC
         Wvo1kUFw5YK4dK9BLLLXs4FQmO6ixZu8hW/2M2zBUxBBpuIZ6hjcDC638O+bkbyT2tk4
         vjRQ==
X-Forwarded-Encrypted: i=1; AL+hErHl9UXDckcydrrAoKbEQHHWJRhg+Qmq4IDB3M9fmjfFKSBnc61XfaZ5rTZ85oBSjuyJjV2ZMw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+JXCGtMYXVtHb1DYEYXEw4bDl4Uce0808hXZCN3bZRfd8AEyX
	YUVTmj9IBmjZZWL7zPBmsbmVk/2p79ywbEhWxE69TCwzPIh75h8P/sI=
X-Gm-Gg: AZFdTZck53DpYdENJJr3LUeIg+Ex62Y6zYjAOv97jliyZ3FImDTdALrZDOT1Lc4ViNg
	6mB7golSf8pQxXMH4jz+jtVMIGt6O3TwxUHvNJ7rvrmlGopMtOsrn7a5GNgKUZ40TAAQzRheZSA
	DOMzhhUqfl2I0Y50Rb+zicP3Ruifm+iV4ss7KeSBAkPwcj0lbNm9aUHwgDfB7Xjz0RIQ+3YS+/k
	pmbBwuLmq8Hr2ILU4yuN5SDNSa3gQKwmrRtMkY7Xa5P8Bleiqlapr+aW7mqTQdH4QAwQBTTo0Wj
	L3m7StIKnFprgDIgTa5N9ovwvDIS8q1RqKgpxx319xAkWJ9aannf0SvF7whUKImymY2Jb0asbes
	hRnl+lR+LThdI/maik9xA16was+hDF/q4/yqxM11Gzr60S5+JXDpjei6dMNFBRJNt/RrgfmY1Os
	MMa2Nh00M0RevF4QfHOuvD/zNItDxS1WtcHkK5Dh2IJ++XlDEkZxw9MMnOK3FQa+hXEkVrJXKuz
	X+q8Y6jv2+uGT9q3CwrI/JiexHZ4C5AaqFXfuVg1iISDrkC9KFqG4uJDsC71kFQzF4aANsVJvvW
	9RBa5qlyuE0jWbMkXPrWA6HQ+mL/FtQoFPC35K4=
X-Received: by 2002:a05:6000:2c04:b0:4ef:f799:cea2 with SMTP id ffacd0b85a97d-4f00e1e5afcmr46041947f8f.46.1798761399180;
        Thu, 31 Dec 2026 15:56:39 -0800 (PST)
Received: from debian ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm38955177f8f.4.2026.12.31.15.56.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:56:38 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, linux-hyperv@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] hv_netvsc: clamp pkt_alignment_factor to prevent
 shift overflow
Date: Thu, 31 Dec 2026 23:56:38 -0000
Message-ID: <179876139840.1340648.10609084652401466398@gmail.com>
In-Reply-To: <179874304956.3287.17606567406320262999@kernel.org>
References: <20261231184518.4045250-1-tristmd@gmail.com>
 <179874304956.3287.17606567406320262999@kernel.org>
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

Answering the questions above:

- Discovery: found during a source review of the netvsc RNDIS
  initialization path.

- Not triggered at runtime. A regular Hyper-V host does not send an
  out-of-range pkt_alignment_factor, and I have no way to make the host
  send one. I only confirmed on a Debian 13 guest (6.12.117) running on
  Windows Server 2025 Hyper-V that the netvsc/RNDIS path is the one in
  use and that the unchecked shift is present.

- The patch is compile-tested only.

Thanks,
Tristan
