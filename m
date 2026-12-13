Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203140;
	b=WqOO47nzuWCaSxpiUYX8McqnunWtGmK8jpbdIrke0HZJGGhwaomrUp6ZmahNmwi2yzt/
	 zit4U6pelmCeLwzb9YcgT8ArYmEmY0PflC7ayJETSUrz6yqciCJM6RGRRZI+rwNCFNxKM
	 RTixfBvbx2rXPGHf4f3yVbF4cjwPyT1Vq+FgQozMoG0qTDxnrvIlAtdaofDv8skNr3S6n
	 2wozdqYoZs3GCyC5bFT/gwEVfu0KAAE5W7UWiBUWhayywGOsBs/rEHLJimvNd1JUEyOw7
	 HFtaeHJknhQrmWq04wLbX1J0BiT7ql1klNt3NuwTv0oCsHGcY5NnEhnw1X+ah6dHHWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ry9yMZ3vrTReim6DhLMs5z4A2K5vUJ/oa6cAnZlqQ4E=;
	b=BlRho3hyC9Ghjv8fr+/diwZlPNOW0GEiAHIZ6ZfdWtjWjIskxZj3neEsux8T5o/4PdYm
	 aOC3aujqZAk8UHi9X1JrMJ68e7ML3XYfEYg187c6uwcBMqWnz4Tphyp4U8x37uaBNK7Ps
	 8MAiMrgpAP/gk3Qysxhporu9F+3tBnHFrlCfUMDdmAdu7oLOsTemyKi9hfY0eQS/9Re+6
	 MD9VXAkHCxcqIFAvNhSTqhmqOKyAjtP/IBxuzY7fYBP9HUyMftsMQg3xIonr7qQAenDxL
	 c5MnIaf+kRdqi3h/YrRtIHSnA1d9y8aH6VLUx8KHSVvX1jiPgRMqU79dQ1puyeCVRDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yanvWgw/";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34662606A331
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34662606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yanvWgw/
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386ab9ab619so4494766eec.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203139; x=1797807939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ry9yMZ3vrTReim6DhLMs5z4A2K5vUJ/oa6cAnZlqQ4E=;
        b=yanvWgw/uA5GpH0E+/9c6VxlwIQAG0FE0ebeRMxJHnzIhQ0/Bi1eGa8riSWVv63FEQ
         Ti9Gx2sbtyD/KFDoQSWozdDtRSCA3TtTWOtMGGJ2gk3RbmPNiYlWdom9OUyV9arYIBMO
         VSzle4npi0mk9cSHP+qCLcgtRblqSrgb/tWtXiI3K+svtkQ1p10XDzBCvchFZC90iS6K
         ZtPLka3fteqjcBkIEZ5IWBPXscwXb++YjsEl+qRJ2iOFgV+duFc6FcOhCaj95tKNepkw
         VkSCtZvn3qvYZjCyzWYy7Mn8eQ5geMRVZ0J+q/VUH8jEBld5MINxGpZlqeF4cwqzMcW3
         eTKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203139; x=1797807939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ry9yMZ3vrTReim6DhLMs5z4A2K5vUJ/oa6cAnZlqQ4E=;
        b=AEdKYzA08dQYk+msOkWYqzPVkQ9AJdGHmBajybN2JoWkfWgRVnhLnzU2XxbUcj+jl+
         hzznujx65UfcDAFv9o+uPOKo0BTiFXN4I5lg4R9ud4heqKNXYKD2ktaxVIDdM7NVeMGv
         HqXHOKtT5dd6py3CdsHtPf56SJrB0xY+Y8Vp9hoP0rurBrZ9NMen/3+GPRdm4GFct+Db
         8ShAInWUwr0qSz4M77SZyWJveQlSbrWOQHoK6rd5YAjIrylWlj6seOMar+CN7gTQoW/z
         Re/F4l2ODZMDY8aNyPECVTFk3HVNQpU34jyR9jYRwtiSxNqZmnNL4Opirr3gDn4j7i5o
         Jp3g==
X-Gm-Message-State: AB4q+uF+CsazRJ2aowHhd+4r2Jj4XPQpHqO9o1hI1VjuRMAWfj8fXPgB
	bbwCx6M/4v4Dbwre5W9yps76cDLeB23evkMXIesw2GMKa4KYoK0M4gELiomJeQ==
X-Gm-Gg: AZFdTZe09goscau3X1GrYTAP+l0LLtG7z6c/rO7TFS2F0nJiBGgg1nNHrNpgNo/Iypc
	pucIDU3VjTody61uDfYh4wEdb/pdG+BSKyBg73e5qxDMx5joI5m96JMm1eXObnYv9hXWQiPt3Wt
	rQcsr+GRWihBrbfUyEKJuBDwnVVhWQWbQpRNgJ4MaB+NfQfoXDEtMG45/AVOYunVeugdu2Twt8Z
	i3FGNhtCCjv9aVEQP12R5ov0tsYnM5V0HMua6cSVnR7sqfg9RocXhIk0sOvCTPcnJcybQfTN0J0
	nmxktBuFThVmw3MzloDaR4u+a+oThGPLyGWtflDtEbr5NENObKYTW3/lcuKRrNFAHfDDANbvYiN
	zv45cTCca4/D72hA+yiaGBGgxmxv8FxLcQwe0gmG4Dj6BH5GdCu39M2jd9g8xMZ6VJmU5601DHG
	iM6v+Vlue/9xO4xOhwlx5sY921n72wfKxJWV7i4cDXmKvYXHiFO2gAGEVJGSZX3hp3SWJt1y6E2
	XUgzlGeq/9QUO5Q6ovstkzTMrztLzWY9X1GDmKced9Z3dMrwpuaXj0dCq78NIPs1pPbiGJSTEJT
	MQfHvyhmh7RPmEqcmGTo0EeWUsrvjNV9DE9W147V+Yhy1YY57uVp8JigDlIFFCJd0emZC6prpZ6
	/h7/Z0O2m9H9ldwy1H/X/g7+nwXZjbj8a+PpKkkaktWfLxQ==
X-Received: by 2002:a05:693c:2d92:b0:386:c5b8:960b with SMTP id 5a478bee46e88-389f6343912mr6378451eec.17.1797203139213;
        Sun, 13 Dec 2026 15:05:39 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:38 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 13/15] ip: macsec: accept a replay window of 4294967295
Date: Sun, 13 Dec 2026 15:05:27 -0800
Message-ID: <20261213230529.2107201-14-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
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

The usage gives the replay window as 0..2^32-1, but the parser uses
(u32)-1 to mean that no window was given, so the largest window is
refused:

  # ip link add d0 type dummy
  # ip link add link d0 ms0 type macsec port 1 replay on \
      window 4294967295
  replay protection enabled, but no window set. did you mean 'replay on
  window VALUE'?

Keep a flag for "window was given" instead.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
"replay on" with no window, and a window with no "replay", are refused
as before. "replay off window N" still exits 0 and sends no window.

 ip/ipmacsec.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/ip/ipmacsec.c b/ip/ipmacsec.c
index 95d16e13..37506a6a 100644
--- a/ip/ipmacsec.c
+++ b/ip/ipmacsec.c
@@ -1345,7 +1345,8 @@ static int macsec_parse_opt(struct link_util *lu, int argc, char **argv,
 {
 	int ret;
 	__u8 encoding_sa = 0xff;
-	__u32 window = -1;
+	__u32 window = 0;
+	bool window_set = false;
 	enum macsec_offload offload;
 	struct cipher_args cipher = {0};
 	enum macsec_validation_type validate;
@@ -1452,6 +1453,7 @@ static int macsec_parse_opt(struct link_util *lu, int argc, char **argv,
 			ret = get_u32(&window, *argv, 0);
 			if (ret)
 				invarg("expected replay window size", *argv);
+			window_set = true;
 		} else if (strcmp(*argv, "validate") == 0) {
 			NEXT_ARG();
 			validate = parse_one_of_deprecated("validate", *argv,
@@ -1493,12 +1495,12 @@ static int macsec_parse_opt(struct link_util *lu, int argc, char **argv,
 		return -1;
 	}
 
-	if (window != -1 && replay_protect == -1) {
+	if (window_set && replay_protect == -1) {
 		fprintf(stderr,
 			"replay window set, but replay protection not enabled. did you mean 'replay on window %u'?\n",
 			window);
 		return -1;
-	} else if (window == -1 && replay_protect == 1) {
+	} else if (!window_set && replay_protect == 1) {
 		fprintf(stderr,
 			"replay protection enabled, but no window set. did you mean 'replay on window VALUE'?\n");
 		return -1;
-- 
2.56.0

