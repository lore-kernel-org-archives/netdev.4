Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576892;
	b=yoT3zC7mbGGOk4Oold7vJHaP/oraYQwEIj1CHBv25bqtJzNsSYjuvGsKY26di2vy4YoH
	 eDd4yWGQOjSr6qCablm41OauhYF5g2xf3yBcju9Q2d/vIHKD4tCrBsIHWonJfLMRgLNAb
	 io88HzwXzE8GGT9WD9+g4iTvae+17PX4zIg7gXwx8vZCB1h6sdIUrtCH2vsUyXfCZa6Yk
	 htxeORKS2XTDx6H6IOVndFfT/Zwva+90WMOJ81zs/uihk377ao4c3Ihiirz8LCFPIOoN+
	 Zoj+APqZQMiB47ZWddBsmnbNNLNi53ZANnwscsRwA+aER/C5JjojAdqIScEdrYW3bpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yaUbx1/2cnwSCK9dAVh06DFnBTsvJmh4FCXeg3LwNE8=;
	b=al/1NLpAH6FspyLoZ59MKonDbOY5wot9U97luqxjjKII1FEmeAiLFsiU6JwGpCOELrXq
	 Yol7f6G1Jo1TMq6y3syoHD2YAfW3txZn0xkkk9BLLhsy9qUxoXCidgdLUnbXusOHXC79z
	 s85xJl98hGSCU1NxR77ImPUDPyZdOvqFSS8C60v6rOw6NuXzQlCAMV/DSxwEJAc97rXEF
	 fpGoyp4jvCuyj+tBZgTu9zps2AaXBT/dtTd1Gm0t8Kb/jA7++Fx67ds5rHCq5PF9WuDVs
	 RXBMV1cYm471fWN+zI8qOopfBttHdCmU25aUEYF62EtOc6wDbtYkDyIzXUJEr56wD/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qgw56WK8;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61842606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 17:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61842606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qgw56WK8
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so1201014b3a.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 09:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796576892; x=1797181692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yaUbx1/2cnwSCK9dAVh06DFnBTsvJmh4FCXeg3LwNE8=;
        b=qgw56WK8rE976Tw6bY/9N3AjFQ2HarYtN6CO/A/QkIzn6vRuI4PO2sv3xesBxpqToN
         Kh/WrOK6tLOKFYJFrzfwfHsEKmfv+APBTICpY+d+xvQVwqTGxprvrS3+eTzLhB2+vuEY
         Eaa5s+oG8nnwJXNnQxRJI/pUDr9KIDw28nDsejRbwCzBrsEgxJp5E85NhvQAOZWHJdLp
         uOoP1GegBvmS38J1EdV3IEhLBK79VeSdSvqNRepFt+G1DW2VtFPv+7xI1ORJkHFAX4IN
         dNvIwGILvTJCPI1b/mnNYh0hIndedoAgrgEERcITGWyr9zssOFTVFhghywm0CEg0cncH
         MJEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576892; x=1797181692;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yaUbx1/2cnwSCK9dAVh06DFnBTsvJmh4FCXeg3LwNE8=;
        b=QZM9e/lzPI8dU0+5n28kmNLOyKsVDc7E9m8OzElPP6aOmT2ePih+0ou0kr2ZKvC5Ak
         Js6abFc8A1JSXMLNrVX9WL5tPkpmofmGu1DsnPU6G7unwz4svVOJ30qbZ558ZDJGzkp8
         o0nZQ/G+1Ko43ACTLcX4/RVvzlcrH8AWP7sIp6JcHAYJeeFyBYiH+W5wTQ3qpr4oqsoJ
         WRRWcvRuzIdVptQuBVVnWUtWecttnOrRLMqdYC7oc9o3DUjxtkD+RKR25wbNixu+VEtx
         acbHvdZXkxMCYkxDWePIhGGRELj4HmYB7wxvU2buWJVwzsKO3kVP6KMdZed0KDP3cDet
         aX1g==
X-Gm-Message-State: APuU4Z/K2fFUKB6Uz6Hr1pgpokWeEfGO7LVOYDZRSpmF2gcpowfLL60g
	NksVn2ojUu3EBCySK2FALFWUprtuxR10qHWUwQDN1M+pulBaiXGm7ju26hkStVqv2jfoHoKfPby
	+kTD/SW8=
X-Gm-Gg: AZFdTZffKT5jGmyJ+wduuFrl0+RdRsPqx2kE36Glqt/HtdjxZ7LgBoVzImoZq6tpicy
	7ExdsPNGmwaQ/ZX+nPGjIMnTe1+qOWExEphUWo6x8g+x9aL4J6kicNZxRt6dEB1G/OCv8QObQzn
	/NInB1gdgiM2/OS0bQ5IF9cWc0UKMK4AgO8Y8AKKsW0hd8xWux7H+mq9sdv1us/TrnCDbWA4F+W
	BeXOpvu/o614eEvBBfYdl2gH2PuPKfC17ie3GLjfP3gJvseSSxtYKL+T7l4XuIlqVk43xP1zEsv
	oXhUYx00HR1/1pMK6oyIBvmrbWz3npbymumy7sSxxZOyRIPSmHLUFSwJIy76S4crwbcp5vtMGAC
	yaoYoGRSbQy0D5wDBlKPxrDrc1aI3gjByxWkbSQWPsNc2g1S5UboG8dRgno6iKwozHNSEgqgQ/c
	9awYF+I2cEDQP42u4hzT5nDArXt6XUeJv5APFLEpCdvqBhowa57vsDUiIyxaYAqlDa441VQOtxy
	wWfaFw6nWQrEP2nBXpj/rZzjqO3hLDxU3RmVmGFLYX45um0fiGG2C++W1N0anKyV/ADgqGopp0T
	qVOAHkw0fjGWce+3JyHgC/vGIUQjC4PX3kuw/HGsknWxZ2QGYRU9Rqtlz97VsZTARPlM
X-Received: by 2002:a05:6a00:3689:b0:8e2:37c3:7824 with SMTP id d2e1a72fcca58-8e237c37c26mr45694b3a.11.1796576891663;
        Sun, 06 Dec 2026 09:08:11 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13a72732sm4659308b3a.57.2026.12.06.09.08.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 09:08:10 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 4/6] configure: drop unset IPTC and IPTL from xtables probe
Date: Sun,  6 Dec 2026 09:08:04 -0800
Message-ID: <20261206170804.2400408-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

63c7d26f ("Breakage noticed when debian upgraded to xtables") added $IPTC
and $IPTL to the compile test as environment overrides for non-standard
iptables layouts. Neither has ever been assigned in the tree, so both
expand to nothing.

Worse than useless if anyone did set them: tc builds em_ipt.o and
em_ipset.o from pkg-config xtables flags alone, so a probe that only
succeeded via IPTC or IPTL would set TC_CONFIG_XT and then fail the
build.

The probe now relies on pkg-config, which is how the modules are
compiled.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 configure | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure b/configure
index 33d935af..cb3cccdd 100755
--- a/configure
+++ b/configure
@@ -55,7 +55,7 @@ int main(int argc, char **argv)
 }
 EOF
 
-    if $CC -I$INCLUDE $IPTC -o $TMPDIR/ipttest $TMPDIR/ipttest.c $IPTL \
+    if $CC -I$INCLUDE -o $TMPDIR/ipttest $TMPDIR/ipttest.c \
 	$(${PKG_CONFIG} xtables --cflags --libs) -ldl >/dev/null 2>&1; then
 	echo "TC_CONFIG_XT:=y" >>$CONFIG
 	echo "using xtables"
-- 
2.53.0

