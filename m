Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999365;
	b=V7rCeTGrD4zhTbLZ/CV0wy7pjac12IQd6BbaWavTWe2xIUWyb0V187E6bLZk8bBLUwvu
	 zilpgHmVYlCXgheST4TfNNZ+mnESOPQYUezL5mFo+rwq10bp+C4iwSJmAzsQ3AWHFm7qv
	 HgPr0Q9BaU6IT6LdMuXtXIcrcmO2pt2WgsSzjSA1o+xObNLjDCCioyI5i3Onh8ju5xug4
	 2Oow6Z4UlfQMLneefxdH6Aw91z7FI2xdLJhgguAEQcCzIdiuS59XHg0SKOo1sGXbjp17r
	 CbjwIJCwCsSEmLjLVKw0B1CCMCphz21Q3uL5qqTy9hmAjQmy2kTLuRXt5PInznOgvGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oeO8nlF+ygFPNX1j9E+jzXiiHgOEmWkOE+lARil+vJI=;
	b=Sxk9kTYkfS1gFb32ABaFJyIH4NCxEljC7Mc54kaI+6+knFSWTPE1MSM4LHEPVMFI3e8J
	 ADa64fYiaVFXbz5M5cA5qhRsDrppkLwZkmwLHdH7dhquKJN/r1N8Np8LIHJzhPKtj+ItA
	 lw8o0/kCGkvBenti8p4zF0oFfTtGUTzDsAErJqGqCk71CEyX3FDNo7aOeMjLEGJ13PLra
	 lOTHoPJ0RlkXoxfiG7oMvGwg9T7fVYbCQycZqU2bd3o0Qxgk9FDngjjn6zNlgPgzWcZzE
	 wwQFs0eNpXR2r+t6pwqZAadsKHRnBQ6JRBdWiG5h35GXtXpm7/scpb1owJB01DBWNQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00RHXZfu;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76799606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76799606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00RHXZfu
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386cf1041cdso8513766eec.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795999364; x=1796604164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oeO8nlF+ygFPNX1j9E+jzXiiHgOEmWkOE+lARil+vJI=;
        b=00RHXZfui2ANPvudbD+hOE+ZO8ykUALtWKHTQ9rwRDfmqO1gu3HLH6mkNLIO3ccY+4
         LtEKNC53mo1QWOUOTsG6VtP46lz69ngEWuAvP9TJRZHaUwCclcZSoYszJb5BFUp9hljs
         zYABUnH3ZKYyGuti0dh9k6PrTGtSzuHfQjNsKLFYimulKA2jM9JMK7jSS2zKdBvsN6DU
         A6dgDD4KUZf/paMRs4NKoDeatRYB1XsxPX/oJL7avtuyvk4mRjcajMdCCCCKjre33M8U
         ldFWqlOR01QvzFv7P1ala3TSHehSyVPvXDGkOpVLTAg0pwZo/1Chiy0tsuhXWonuLn7s
         H7ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999364; x=1796604164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oeO8nlF+ygFPNX1j9E+jzXiiHgOEmWkOE+lARil+vJI=;
        b=ttMIpv33xEzxILQdeN1yHchzH4P9yNMOSgt9xB7tCjmleg5SyFhn4l25gNGieoRCqt
         z5QhrPDPfGHCuZis1Dp/5DgDjMytAbHSg2ponm+AkoTSf9s6R+dcOp9l7Y4CyiPcXKUl
         nyK/duZZNzGfxwCv7Hj4j9knyQHu3J8AFZc3/yTYqh1OtypYEm3M8CXKVEkItDZCmFtQ
         GODJ/K+qETEqPlWt1o/lMvvCR47xsqjeWqTlGg13sWjUHUNlxLXf6CO+R+zxksnDg2ob
         VtFKZ4+NZjE7rpAMZjCk4wlG8E9pFTZ/UZQrRVquvVGrDpc4kYZfvz168hzA9+svJNWC
         QQrw==
X-Gm-Message-State: APuU4Z8wRqeAS0iEDqy186nFX6LN1aKnWo7iuDiziROzhy7oE/CogyS9
	YWb0LgKilkKI+VBoPBch59qInw/tEOg61+DFv6i8c6c2CFRnEueJ2d3/8yN91dib
X-Gm-Gg: AZFdTZdFsTy0BjWEgr5x5TeF7CvVQVgADfPCPdGMo6Sfmm9wCYhNBXuU2j5TBRe2gA2
	oeqDmJjYeL1vBU/x87Fusa0LU3ADiLwY5vabqmCX9Z0OwnYdBAwtRzH9eLTTYzBNtsyhfKJiKfI
	G+69nkZSt9PKAGVO50JlSzxmvNHjcqG8lb7q1b0dVE9ZsZKEkddubJPNl8oRTFW+nhfiD3Jdvbx
	sp0QzbIafly2ReDtnQLHXuHn1tmFJz476So4yHnyrKmriXTKdcYR3Q5mQA1tYFLhZFufzDTd5nJ
	5t2iSarrCE+L2a/tlGcxQ7I5goMd/UhaI06ibXYOFOjVGFpotRxo1EwD9xS52h39g6J/7rLlebf
	3ASv9qDGz8+ILg/G27csBYXAhRmIbp5tKne8b4gYXUyPBpNUbcbHP/7wKjdp+4DujeGvUCdxp+4
	1V0ljoLzsf+4j96c6IrxI3jQ1ZSm35jVVZ0BtNAiNgIUQQ20Xad+RIamEeNBFNoMuayqV+gHSEu
	fupxwNUF37aJZwkY3C5503FrHUPM8/eRa97Jx3qZjywdhBeMzjslNCsRSRZIQ5ter5tqckGRJYe
	Ol2YjFt4UYRAmKgh4CKmLS7WGxOGCiPxjmCm3pxXmQu+sWU/btXIu30SuWw78+Yl31gsjGIgo1d
	sDuiw7dReFaWyDm57whKYLtvBEkmDXResEpyUAvzO7TJzgA==
X-Received: by 2002:a05:7301:fc04:b0:386:ea31:7123 with SMTP id 5a478bee46e88-386ea318008mr10681685eec.25.1795999363474;
        Sun, 29 Nov 2026 16:42:43 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:acfc:b097:c948:cd8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm88014290eec.7.2026.11.29.16.42.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:42:43 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Yotam Gigi <yotamg@mellanox.com>,
	Thomas Graf <tgraf@suug.ch>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 0/3] net/sched: fix the add notification of matchall and cgroup
Date: Sun, 29 Nov 2026 16:42:38 -0800
Message-ID: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

mall_change() and cls_cgroup_change() do not return the new filter to
their caller, so the notification for a matchall or cgroup add has no
handle and no options. Patches 1 and 2 are the one-line fixes; patch 3
adds two tdc tests that fail without them.

The other classifiers already return the new filter.

Dave Seddon (3):
  net/sched: cls_matchall: return the new filter from mall_change()
  net/sched: cls_cgroup: return the new filter from cls_cgroup_change()
  selftests: tc-testing: check the echoed matchall and cgroup add

 net/sched/cls_cgroup.c                        |  1 +
 net/sched/cls_matchall.c                      |  2 +-
 .../tc-testing/tc-tests/filters/cgroup.json   | 22 +++++++++++++++++++
 .../tc-testing/tc-tests/filters/matchall.json | 22 +++++++++++++++++++
 4 files changed, 46 insertions(+), 1 deletion(-)


base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
-- 
2.56.0

