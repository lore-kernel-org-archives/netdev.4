Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618391;
	b=GaYDfkn30/D3tN45oHx6b2tGLh2R1EMjPMYnqv90r8GZzV7IgqvnXlLquGFrnk1/NQlE
	 T6srC5ml7RNHmR9/ZXUkF594Oy2oCI1Wj6+Hc9EyhL/paaD3iCqVX7se7xx9qJFHeIs1K
	 v3tIQkFTUUUQMS/+RR8O5uR7N5D/5Vr0POMCHiPu4iQ3z/BOU69TDRlKSCFSid1/Opf/w
	 ZJLaHlBC3RgZf7SGhCR6xbtaDJyjqp30ncC0DwBENNpHfBuaX/tldh15wOabh+jAAnirk
	 2vI9vbdwE9AdVgkxOYHH2xmQk56w2vEinqPhgphu23Tp7Kt9dg/dF7h6IXH36D9fYeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/KVAb/DO8i0NGvmuD8P0STXob8wzRWJZlsu64I7XbLY=;
	b=UyJALG7qNB+lpHfOSoln5jectm0z/5hUClWrSkU0zxqpxA/aF3c4lT1SsQQqvHpLrl0S
	 w3V6wtp6zwaPhZy9IwmIWelUjjb4WM8C7WdJO5dnn/oF088eXx00OuBwDxXU+0ABAfiT9
	 EwU88sijR1lQjxCMzb6TpFYApZzqWU204M5bmm+lnB5PNLgje50vvWODoyGfOK8EUjiZp
	 zFkgp7JoQe0pdXxL+iD7rvzSgNrXwu+WJDxTh1+sdJqD9iSwGNE/Vga+7zF0B6ZYZLsUv
	 IyVsN8Rcjb4hSH8gSpkrCzeeyiQRLGaMax9C9nLdhX5cxpy1f6EXtVqlZm9Pk/+28kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2bTYQpR;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F9B606A68B
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F9B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2bTYQpR
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33c10faf6easo846894eec.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798618390; x=1799223190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/KVAb/DO8i0NGvmuD8P0STXob8wzRWJZlsu64I7XbLY=;
        b=K2bTYQpR4+vjs6xBYnqsYV2V/dpIBvYZkXpKWFDtwXLDaLOvSxq2KW3igXZBcglJEe
         q6UpSRXWKzc9k4EXYP4had8wjrBVqY1PzF6/eNosyKQN0gp6Ocn6cO7ksvNztn+/tGct
         5ojaMVtPN6uF9/lkAfE/rFRAVPx8H96FlFww1sWeTqu8O2lcNHuABt4Kns68/NHN9wuv
         80M2ytkg6SXdwuctE3QmiYWaLxmgNla2nsJTZ7C2af/g4CdMy9qfNwVAf5TM9jP/Lg4J
         Q72FAbAOFffaMIhL1Qt0v9Q59+lTN9aSvuxU6eG5hneXCSFVrHlFmHOvk7yWsgw1+uMJ
         I0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798618390; x=1799223190;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/KVAb/DO8i0NGvmuD8P0STXob8wzRWJZlsu64I7XbLY=;
        b=JTrLDJPVFtotg2h8Uy/P1LOmhxRVxn2Mfl9+2Wiv3KIYvNIKe/tAK8OaUnWrLShuEt
         yAmls3VqU6IyivEqi5aU6s9SThFbCFekMh+zun53O6y/rxqZp/r3FYZSEcVNjc6gilDy
         td0pNV2WzlLmyHcNlUn/yxjiz9+0Pgo1EFA/rm18rNLOfK9XtNO2md3f3PjW5S8sUGAg
         7cxebMSKErwGKdeu9fAvz7X5H6q6JLzZxuM2aXiJpT5Xx0K3vluZj3nSVqrHEHMi8Qop
         3Fqvj5qY3QJ6VxLcw5hH74pHia9duWZ6NMG1xBGYGl9XBYqrNqjI9Uk0C54VRuojlPDb
         RQjQ==
X-Forwarded-Encrypted: i=1; AL+hErHZA7o8HlfAi66GsT3PLeztrodlsTD+RxMHcJWR1sN+q4JwnuHH3QohT3hwawQUuMT8IrKJ1rI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjGvmNQLdL6j5KYk+bg0BMn9txDA2CGkctyyCmboaZQWRKwUfg
	CVylmAjsdIIKg44ppqCSvjlZItBhUsBMEkOxi26vSX5NMJ5ixpFvjXaw
X-Gm-Gg: AZFdTZfuRZs63vJWtA3AQzbq//9fAk2v13mWCW7mOVGmlxEfwJ0JRxiGUYJvp4AjGBc
	1sXApRZ7S9iWZ26JVc3R5I8z7nB2iVLKg7IEMmyFus9kYMBljgpPEZ6AfHia7iTPpdRmXqKuMJ9
	8kBgLbwqACqBpzUiOm1QBkuCEHNz1TK1BACZWrBPf5jDdBHQ3bomBrvw78K8a37yAegJa89yB+h
	wRdY8MtIQsAm2W36E8M2tZ6Eo/guH2fT1kAlKFCgKDpvX2e4U6/yMBGRnvqgWtvo+fyA5mB7Mw4
	Uh5VPDexCnmvSbiFgEh3b4ufJL7gX5r6M3LaMX7+pwpCGS30JcvVAkowo9qon++RP+pJ/Xv+S7+
	Ztbk+UXLuFdImunHK22ztuNmE6xl1w4yHqL3mF7Ff98TiOvx+cpFA2z28vlJyuEZQcAd3/42daB
	74RVDnFEBdp8RyE9RYYyPjVJXW6ADeNtk/GyBLR9OTC5p3hl8ZAzEXeYn/ab2oZKpL3jclnzNec
	TCxxsSVqdXZuS1xiND3uzNUFWvTa3FwXI/GCLy1YeDGbTGp7fGIoKIUpcUvj8GfxdV9VcHfbwsj
	DeBSbZDrUPwVimEjl+Ow4AZMApHZNvFsRXfMVuwiQlLYoMQkjEMUrUlUtmLxTEU21IMUq88owCe
	R8+9T/pe2oEv2/2xcSkZj3nLjuhT/3DDN/OI01GHJ3lP1x98m1BTugpg81gYYMSim8ojuRUyBrm
	C7zw==
X-Received: by 2002:a05:7300:434b:b0:38a:7b8c:f0ca with SMTP id 5a478bee46e88-38b277ec1d9mr46438479eec.1.1798618389770;
        Wed, 30 Dec 2026 00:13:09 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm70511667eec.28.2026.12.30.00.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:13:09 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	aconole@ovn.org,
	echaudron@ovn.org,
	i.maximets@ovn.org,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	marcelo.leitner@gmail.com,
	paulb@nvidia.com,
	yossiku@nvidia.com,
	zdi-disclosures@trendmicro.com,
	aconole@redhat.com,
	echaudro@redhat.com
Subject: Re: [PATCH net v4 2/3] net/sched: act_ct: check the link-layer header after defragmentation
Date: Wed, 30 Dec 2026 17:12:53 +0900
Message-ID: <20261230081253.15975-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <179859192190.2435140.8018061068078739640@kernel.org>
References: <20261226055012.2343-3-z2ad0nam@gmail.com> <179859192190.2435140.8018061068078739640@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The High one here is right, and it is a regression from this patch.
act_ct on ingress drops every reassembled packet from a device that
does not set the MAC header. v4 also drops a routed packet when its
first fragment came from tun and the last one from Ethernet. Both
worked before, so please don't apply v4.

Jamal, I see two ways to fix this in v5:

1. Keep patches 2 and 3, but don't drop when the last fragment has no
   link-layer header. That is the smaller change, but the tun and
   Ethernet mix is still dropped.

2. Save the last fragment's link-layer header before reassembly and
   put it back afterwards. That is about 60 lines instead of patches
   2 and 3, and the mix works again.

I prefer 2, but I am still testing both. Which would you like?

pw-bot: cr

Thanks,
Sanghyun
