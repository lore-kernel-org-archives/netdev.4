Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564432;
	b=Z6+GWKYSO3AgDyBeQT3li1AdOjaUo7Rsl+jzq6u1XWaRhtHp3ZXqDBDFPEh+xlWlVyQT
	 0a/N/psMgBP6AhEVJ1SMkeCsqJmzmaVxBU3xKd1MUvJ/2mMGlZFDUvaJvYmBZaiQ5xNHk
	 v45HgC0KeVmmMifbPmrb5lbihQ2bfQ1Tti516X5sR1S3pp7xcDickVAnhg8VQ7FrHiCsV
	 OKfBmsgvUUo2x37OpsLMRZnnskzA1hkaat+JRQaa7HYpr3DjN7UlItGXuLkxlJUOeZEUv
	 khTJ5Rijiuql13iRjtFIKEUBeQAZFfmE0efz+rOnwVdVOoalsdcoJfT8Gn/r0U4DQlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b6FPhGXd+4ne8LPh0UKZhI8BuORBJAnTWd2fY7Vvscw=;
	b=P3GVvEisCpexHs/Yfpp2/bqWDqAElFehgGbNmfGKNJ7rNfMjzTGEAHREb6S7HqnXWhGa
	 lNVLmSi/PEKnTdoRaVwFUGURc0jcqmJm1NysoTF6gbF9vYosTZFPF8MTahOFVXQEvR5of
	 sgumnBobQ4XMThknMfHHqDEj3KohPwjkus537fsRiTDGyk5B0uQRbWGcyWsLCc2ottG+A
	 9jA99KfRX3Rc88KJC4SPR5vDIRozyQFwL32Ahp2OEqj/wJGiRVO1AFe49OsKfQ8AqtTcn
	 8f6v3NZTk9XnKRznsWWmzTbNrO/v/njsRnHSQ3QH+1zRde4/P2kVbb1nuttzanmu4OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/Q5STLH";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77AF606A32C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E77AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/Q5STLH
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so2479908eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564431; x=1798169231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6FPhGXd+4ne8LPh0UKZhI8BuORBJAnTWd2fY7Vvscw=;
        b=f/Q5STLHwqSv2oP//biGxjOuJNl1K6CRroMDnKt/DwzxGHLDNPCy0LTDhxsLnoNNbq
         ynP5bw7otSfNPItc/Mf7flJ51qmO1oCsoBNc6VjcBwDmqD9WbA4VIK6sN8r9W4PACXQv
         2a6Le9a8n8bGwIKinMiSwk7Zxk2l/d9dQruaaQthAXG7Vs1FK098FTrkw10oJ8XmtJoT
         p5FGWFREw8KEt2SvBien23PYFtl+L0OCtsFcdnjHqMTRFPPqYneqarupn90Kf5CuU9zF
         8BnJB2sDpYhD9uvmvOsqJ1H5aYrpBVQQoPSINtLgF9astX2bAD1lThPuDfEcEqC9UBh1
         MYMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564431; x=1798169231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b6FPhGXd+4ne8LPh0UKZhI8BuORBJAnTWd2fY7Vvscw=;
        b=zy4VGBQYrq+Fg4toefG0wiQoRveF92QOST36jl1BAA/ujtWNUEVo94g+qhm4XX4eTk
         iZ07oi2gi8uys2KwGqme2eWwLETxgQjADfmBhVfqDYZyxSL8L6g1dHwuk8987ngyFE1l
         1AhI56KpFAiHwJxy11lbrJQTdQs09EELQ2XqtPq6/UJ+qtSWprJxkA4548M0d88ixLqO
         iK8CahkYYhEFPue0umgAvSpc/H0K0xZh1+YUy7sN4bvvfryZVDmIG2/d7LSg5iR4AQop
         ET7x6h53xtngUZ6SCgnpEcxRhTTGFGLEA/LioPRJc9EI98aShEotDgR57MR9qn52UliA
         ZUNw==
X-Gm-Message-State: AB4q+uHj9uH9NoLjAATq/H7PZ9ffpMwDBn6Dk/sYkYuTfY+/Zxbjs2o0
	topFdz5+fJnQpfhdDFkxrnSX4UhU7HIJgzYMYfJz8jrmmL7Bv5Td7ruD
X-Gm-Gg: AZFdTZf6FRFIa+je2tYanW9RjnZtuh6CuTFV0QZB5zgtD/tQqyNeXfnKYimlbU6THNt
	3PB73xwC7y7SlNa0y7Zj4WSyYttE4MKQjBHFDhVzQ7LBNJsV/U9rxJ9rWOdWSDPj1uqrzFofXS3
	B0C0VEv0DoToMEW3b+onLOjYQ35W3PEKBWkWFxxPYYrhJHIl6Ck7xEeNg7ClAHltyLjMlxk/uKv
	bznphpvTxyVra8LASItXmpjkh8HCBRzmODvexTaBm8nJVpNbvZKGfjjNyGNncn3BOyIw5qq1PuU
	uBRI1vG4kan5LnlSSuEIin15NyJ4OnZHhhzmaFj0+UjsU+OTW1vqGJa2j3mTz532i0zv4c2CrZh
	Cr3RvutT9QVXuuM2R1Zuxbp6tk7G5ymf+H/tUK2ng/hzzQ46Qtqp5S1V90tdibtdfWtqRdH0r9H
	xSCeP76aSJcQqaTTZLO3fjZveIgZoQfXf5YL5FlhdbllBCSLCdUkhEcLz88suG01CElojpjIy3i
	CRBYjNeKl4ebTSIWY0lsBKk1xffN8ytTYynXPE044gkREmkqxyLQ0XEtGDj6luX64RbcgwjT9a7
	e8siX4tk0/dwS8PXKo/f+brVeGq6CH0mbVATOykJno7PwL/aBsDtqCGoxrvxb0N/MeTFafRAr3Y
	zZxhu1A+GM5jhHCkdOqzwbSAbPisb6JX+bPjmqPyGzw==
X-Received: by 2002:a05:7301:e22:b0:386:b070:6f1c with SMTP id 5a478bee46e88-38a72670a66mr5311509eec.21.1797564430810;
        Thu, 17 Dec 2026 19:27:10 -0800 (PST)
Received: from cmgs-mbp14.turtle-clownfish.ts.net ([116.88.205.165])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm23536505eec.14.2026.12.17.19.27.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 19:27:10 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v7 RESEND 2/2] selftests: net: add a test for vxlan snooping moving a MAC
Date: Fri, 18 Dec 2026 11:27:02 +0800
Message-ID: <20261218032702.21626-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179746740266.3147.2475547361357345179@kernel.org>
References: <20261213152746.1354-3-ilskdw@gmail.com> <179746740266.3147.2475547361357345179@kernel.org>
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

> [Severity: Medium]
> Can CPU end up empty or set to text that is not a CPU id here?

Yes. v8 reads Cpus_allowed_list from /proc/self/status and skips the
cached-route case unless the first entry is a number.
