Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877566;
	b=2VuRM95K+Djt+xMdFAcLN+a/2F2pjmkJXF5di4p1ruks+i1ty/Te5X2hnB4Cipa0mGsK
	 C8tHKhMiDheHUgTw/ni/J/qIi9t1nuGs4C6FgCQNcS9Tlx0r63pHvSGVKyT0H9ykE4yEz
	 w6/5kdr29UrH13a2I2MvJbnC0puJ3sGvU5WnLlrjC4Xqsx+kQZD+gqPhJ0ln4cekNLT0j
	 KYFbYOZqjhpKVUEel5Ulda6HjghkkryAEx1cQfECnaD1ZGVmBFLB6QR9zhjsmIloi0VLi
	 gAa9mmfeAT1jUnWGvDLcP97WpxfRr44GhU52POFHE+0z9tjEZ7EBbjlgBzW0yANthRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m5KVLSXbLO73wKq+UqACH6ricZcsO/Dt3gjEkQkH4Ms=;
	b=L2oR9IntS4667zy6xFSbQGEXRSkcvrR0LOW4JXvFMBC4tqwO+ZlZqniByBnEEqeArboX
	 uNMAqLPQqVowM25bdsEnBF1E499zcHgkc7EUVYgGnXUF4NBpNd30GX6DTJDNbIQoXyWO7
	 9ccIk2yxpb2vilHueLGNvLURX1jYXyPNODkmMaxQNSjfeA1d9LF7A4tlRe7N3idz0LFSr
	 HneAMHcTGrS68+0jWbXvNjn0O+aOlCtRuHvOF6X0DLDiQjNXlD8ZPIj39hyB9gL2jliNg
	 646E3BKYa4fpENGpWHFA7Em9FouWcj0dIkrasfPYY5sTfP/CRoU5KHZizialJZguQeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUrJ8zEO;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F596071471
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F596071471
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUrJ8zEO
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56077e73778so1371cf.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877565; x=1798482365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5KVLSXbLO73wKq+UqACH6ricZcsO/Dt3gjEkQkH4Ms=;
        b=tUrJ8zEOJIFmQ6ehAOgchKKuq0/59aUABjn0IYBpDxGoD3Y9DXMLlAWQH37lUSmX/s
         6QQ11G/SmGpsyBY9nToF6/zZT5TUM6MlHWBY4cOQXt77FQXmouphWh+PTs04jzWKQxON
         Lup5Cu0btpRmVW4Hfw4eHExekZyDz2EazAczfKHBLi9HBNspa2ico/gSABDXZbiYEAKe
         SIbyAEPIX2WSxq8ow8lnG0iNWPE28ErOaELFIyCOgjY1mVwXfE/3Byh9WZ5GrxlNkRsC
         uen3WVANw/9iumTv1QUq4vmec1BADDoWMFC6Mgy9PtK7ZJx48p3kyf7V2p7SRA6uWEy6
         yF5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877565; x=1798482365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m5KVLSXbLO73wKq+UqACH6ricZcsO/Dt3gjEkQkH4Ms=;
        b=N0ZPmrQLBjZci27yBxKiFCaiKuME0GjKVNt8CWXMyXGEC5oC5B5mPWXHgg5ksdfnGL
         h8Ke+IuPf8DROgBTvCY45NXbtSDXBWKR+J1/jcc1WnPoHKprlvFG3Sy94cKK/U0Ty+ui
         Wt3iOr1E/uwH5IxBntDeO7vXXBlP7WuVahV64GQIO8Se6Tqdm8oAU9pQXgfx3FHL2Gk5
         ZRqMWJgnqkEJD9cFF1QbWVTKO7jCQZncnzGIqMt+xT1n/fFW+GaB3z+Mq77RGctqaw+e
         pwVDbAwyeFdsDhJwFsMfyTi1vrvDmmOotPvYhhHE9TH/BWzp8IFHdnuwLV/wFqblkM00
         x+QA==
X-Gm-Message-State: AB4q+uH1REoRBTws8EhS22G3v/e2H+cCWOiDADJbLqUPwLwFE7Myi1L+
	PZJ9BfnwDb+rR6KLQFfPKaFBBgd46YrHXqssUyjJavUvhuNvXtwz2rPPQ7DCiGH1Zz0=
X-Gm-Gg: AZFdTZeogN58bTgIWDgmAvsyhZh+fm+x60Di9r/ccgZusnaBkySrFIqIKns4fg8BuXi
	opP/06xhgWObxtmU0s58BSNkfw4d7Xr0rd8KQSalAT4SGTIMEv02EIDkx5INeCp7Ecth1fMAHAI
	5SUPjdKuznY5pJ+YeF96Ov1Imukh3KCh62y+Ggu2yGlsvjaxYZFm26LplbvlKhElhlNKpOHYuuN
	I3nJQmpmwa//tWCQo4iyM+vqQWA6pTeqrzg0zZodme05cZQaSQUYJ5/HYmcP3vlpyJQb1/SR4lp
	BXA32s8MLj9aijtP9L+0awTijXbfB/yVmzNpTtrMecQgSywVviIMHOP5z8teefWo2RJ60ti+GIk
	d/H1lxwrWf8bSCER43gwxjPPrADyVfVBrnUQVhE6b44nFrikC5LDtgcUG2sm8o4sSLg3I+Nukuz
	p7O37hZdkbSjwo1MU4ODKN6r4WtkwVvmq5E0lUZK3y9QAH9kqT8VvMtMraHWaRLQX5uM58WDlNi
	9OHyPf3GgXB5IWD2n4nsTfFOSKSU74fmd4G5n7hedPuxuZSorWeskS4j0y/okayNxvx0HFBLqPW
	rcBfpSStWl3w44ZfNVNfrDTIDl39yR9IbryTLJjRHSzosuVwJ3JGZoCwGmRTczH0mvkYp3m5hQD
	Upo/YXCiR7GTYMqh49L6pQRy1hw==
X-Received: by 2002:a05:622a:1aa2:b0:55b:f621:e7cb with SMTP id d75a77b69052e-5606a5048eemr139510731cf.21.1797877565073;
        Mon, 21 Dec 2026 10:26:05 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5608e253e1dsm849901cf.5.2026.12.21.10.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:26:04 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 1/6] net: mctp: serial: terminate the KUnit test case array
Date: Mon, 21 Dec 2026 21:25:55 +0300
Message-ID: <20261221182600.50250-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221182600.50250-1-ndokutovich@gmail.com>
References: <20261221182600.50250-1-ndokutovich@gmail.com>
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

The mctp_serial_test_cases array lacks the empty sentinel entry that
KUnit uses to find the end of a suite's test cases. With
CONFIG_MCTP_SERIAL_TEST=y and KUnit enabled, kunit_filter_suites() and
kunit_debugfs_create_suite() read past the array:

  BUG: KASAN: global-out-of-bounds in kunit_filter_suites+0xc4b/0xfd0
  The buggy address belongs to the variable:
  mctp_serial_test_cases+0x48/0x80

Add the terminating empty entry.

Fixes: 4fa9c5181cfe ("net: mctp-serial: Add kunit test for next_chunk_len()")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/net/mctp/mctp-serial.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
index a5070ffa9a95..0ef28dd3c83b 100644
--- a/drivers/net/mctp/mctp-serial.c
+++ b/drivers/net/mctp/mctp-serial.c
@@ -622,6 +622,7 @@ KUNIT_ARRAY_PARAM(chunk_tx, chunk_tx_tests, NULL);
 
 static struct kunit_case mctp_serial_test_cases[] = {
 	KUNIT_CASE_PARAM(test_next_chunk_len, chunk_tx_gen_params),
+	{}
 };
 
 static struct kunit_suite mctp_serial_test_suite = {
-- 
2.43.0

