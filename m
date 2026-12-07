Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659569;
	b=5lc9TvR9dWJ9nm01XNOkFovnQK2N/UmrXIYW0fdPRsaHH/X15MnWTu1TFzrdar04isfP
	 sXI12kCAwAGx8A5NZRWTXpl+et4qRRj48FRwk+SEmycgQANpRETR+YxAJ3/2jqvzFjp3p
	 aXneCsHSbfFtdtUQQbGqB74oENAnjvw+SnTQf/zeF6h5DKFQAQJH2r3tYp4utQwGCoTpS
	 OVE13x6kMwcNYSlIaHEzGy7LRlKhHpaGBWFdNLMvjfZ62yGHUNR/B4UyIyiu83w10kPp/
	 c9d3qMcRiAGCmXUNOIfx0y1CLx58zzGzA4blJ58eGzAiJjdGEYuz81DLe28cnQUeLGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kV2xq9HlDqPyGz4KVzb7HyIdMGJ0gePBBZB4Yw+CUBM=;
	b=yNxUhkdFqk6f+kY2jviwBWNqJ4ckkuEIuk8XTY2IhDnZHoCMzr5sk/ywntZrhi7OgXD8
	 lTuvSqB4Aie0GAclXGaPHvkVQJCVpweIQrWYyYUGERItJqc7BXcMokqZlATGpjCbf+JuQ
	 zq5Z6hmhmZusToJ1E2dFbPk7lWHK8dwMn2BWKgsv81h3xqVUUqQLFYc3Uh/pi5FL9J8EA
	 IapaTnGVEImYio1EchN7b0GWJ131UEJSgQbbZ40oLQVsltTqUZabPMrOMTgRD9iFlzXz9
	 VhaXMSAK2p8EiACXlrqi23/NkJevk4wd/0tYXi45g/qHUVl8EPrO9YW0r5bp88wXccw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uI2D6DVj;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7416606A337
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 16:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7416606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uI2D6DVj
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1251720b3a.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 08:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659568; x=1797264368; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kV2xq9HlDqPyGz4KVzb7HyIdMGJ0gePBBZB4Yw+CUBM=;
        b=uI2D6DVjm2pGogx6vuzu0KzNn3tyHpMCkVx1hcx2H4HKfCN/gY4yzZbEzBYxHYdw0a
         wrOmsjJX9WC/b6MrfsZtwTpy8e04R5FKJcmy5z1ABvKyWzS0RKx9cytaQYT2NWwowgmj
         AxkEfTh4CFPC66xFRyfSaxmujsX1VbAMl0Q5bkcftRKq79IwPVLJhyjLZK1+cEGCLV0S
         sTO9zwz5WMDC7Hr5lfZRufRYzOSJ30pqKl/vL7Qtjx5wnEw7hjOVFiQgYMW0yJNpShg6
         RT5nTQHZgHQeXclTwTjZkQv7RYVcYdDti0QbxirrTXb/bbUhHCXHb+KPlQINiAXXyODH
         XyIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659568; x=1797264368;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kV2xq9HlDqPyGz4KVzb7HyIdMGJ0gePBBZB4Yw+CUBM=;
        b=CgfMA5b0oTbQDn4HWq2niNlzni91FzlCpFWnSgDBX7x65cwZVJ/1R2h+NhS9FzxsSM
         thnh354bA9ELueGOk3faRNKj2Jtw+Cejef3LyZgm7XVCbfpzZcCwAKQYi3UoUJuauAc9
         G475oITJvWm/naogh+wxXv1mMPeNOHE0q5xF0CLVSoaXv+awBUqyGXm5KYeTcPhFou3W
         lnYDderygD3UCurqxA6OeVjsCBx+C1RipC3cD3HmGMmzcf/6u4SVSI/c+SbzphUXLnhC
         zVmzgqa2RZnrenBzmo6747CkB8tYnEfANN61y8V0v08n9eekYnUrwxXzN+9K/0OZJClG
         P1NA==
X-Gm-Message-State: AB4q+uExNRIn78gw6z7dI2b+QIQRWWK/qkWyTDo/TAJ7KXrnrxxvtBS3
	IroBtIHFll3zYMH+RNGbmGAiqJm8q5XB4A1qq04Yvy+y26gmSJqD4fJ5SdArU4Mz
X-Gm-Gg: AZFdTZfJmXXXJZeO8BhLpCeCrzbDPAN/MMXvwN/sPMnXRFUe+TinNy0m04rhP4YVm6r
	Oo4xlCdZiWLN1OaoiQrPNf24dKzaePTdCx6ywIQpITDwRbUd2mqYvljGMTNNLf3RSFJu3R0PQDv
	xKrJwTtG9QOi9Uew6rkQ01pIKfT9/PJheZE3Qcxv7vThCeXpgohGorzdZMzCWjgj4+Ph9zDvggj
	jQ13eiheP0Ma64KslZOwdyRGaoDGmjzMeFJfUkoO3f97QEYmfhsH0Y0B84JHun72xB2ZZc9WI1J
	YpGJwbNkUHh3GNBzMqPwkQ2+DPuL3Q0sOOdb4fL+j2QOQAmXNMgs20QPFT7IOcTymBQxH6FEJBt
	dlqAQ/vIfDucir83imzYghFptHn4vn206KDYwNOAoxnuX1FndF8bO+S5aEcOdJ33+TefNGQb/q+
	SBrf5Y7y3a27Ryh1AG0Bgh0MxPgjAoSMqlMXekIpukTsw/+fDhpOLLccB6I690kaOOMOtSOptyn
	sRsui1FEtCeJl3yRSJIpJCZe+1+4WOvsjdEmLw3hjLMbCmAZ/tRK+wuuzQhzmMiB31aSc9VQHBu
	9YvtDjH4dyOdr0ydWMaR1ORxAFeZHApbJqifGAxZjllZZkaOgmbVFA57ZTqxOQ==
X-Received: by 2002:a17:90b:240f:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b7e5d32f92mr3327231a91.58.1796659567758;
        Mon, 07 Dec 2026 08:06:07 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d78d88sm23690552a91.13.2026.12.07.08.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:06:07 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev@vger.kernel.org
Cc: daniel@makrotopia.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
Date: Mon, 07 Dec 2026 16:06:01 +0000
Message-ID: <179665956113.1196053.16009413582624870659@gmail.com>
In-Reply-To: <179665778498.1183099.8246812044237467973@gmail.com>
References: <179665778498.1183099.8246812044237467973@gmail.com>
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

(Resending to the lists as plain text; my earlier reply was rejected
by the lists for containing HTML. Sorry for the noise.)

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code: in
  mtk_add_mac() the -EPROBE_DEFER return from of_get_ethdev_address()
  skips the free_netdev label, and mtk_probe() jumps to err_deinit_hw,
  below err_free_dev, so the netdevs (and the notifiers) of the MACs
  added before are not released.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
  on real hardware.

Also adding Daniel Golle, the author of the commit in the Fixes tag,
who I missed on the original submission.

Thanks,
Alex
