Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822522;
	b=VcnAJ6FTSf5sJ122n8BhMr7TcnnPOT+3Bq+HJYfVnjWrVwzqokegMM1dyi+l+f5EJyFr
	 r13AqTz1/8D0RIStXAfu6J8UT4pkh9+1ipIcoK4Bermzglg/Rxl2KzuXqrlqYlPjKYL35
	 H96W+Bo/bdelOIQnuw+dJQtXMbYNcM8G6zjM60LJ1kfuKvohuF/TgJTVrdZsrVaFBvcd7
	 EWthgWoRW4F3tI3cF3lwF7O1fZ4efRo22Y8tXunRczOqwyDHHbU7181iUWOwCfTDA+ysv
	 35pmUGQDSwKKsN7TC3pYUo4+if/quupla/w9/gq2mbBoPIWmhIpgdB2osT7FsMhMUYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jh4H1H0+HkwbxGkq66WoQIrtewU1WpODsa2IoTiUrOg=;
	b=d3cdnhlC/ar8OLH4OZ/1OHQha9nqMuoZWLHtp7PnIoT8Vf6oVYI58HwMJdF5ZesIZhhu
	 l9fuWzlo1LCnPb7bFsCtZoWNs+D2rmJ9VPo9kZpGKeti+gJOVdfmYYJx+6POIbLMwIUDF
	 mlqdA0TkMnkb/UjU0AeWcAzIA7W3Ej8LJt/bYt6mZSMjzSQmB42RY1WQZwIKw5Ms1QtOk
	 RZCkCy9rHjIIW/FvIwLbmFig3vTIEvf+OCXCOG6/C7YNkO+z4vVAGx18k6kJYrINRdZut
	 TGmSPZ2NUeOFApyl2H40mTxgv+A+f6XKckuuOuNIwHHAD9Qj1Pe9+Pi3ogCdTr9cJmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfFLEAJt;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD54606A6BB
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD54606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfFLEAJt
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b7c5cd6c67so35024767b3.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822521; x=1798427321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jh4H1H0+HkwbxGkq66WoQIrtewU1WpODsa2IoTiUrOg=;
        b=rfFLEAJtC7QPVEn25s0jyXpIKq+qjGkICznrsbMNGedtBjJvODtrOdnSZCyL58HDFR
         9t1lxXqxen4e230N+QbPUzKTnoo+TjQ9NJWctY/M7xjQrermX3TehjAevBbwr0LhBQRU
         9XtdZ6s32QaRqJ2m34bTx1mOIOKkvWqu1FFo/HA5M63iaPpH9uT+YQh8lZ1QCkYdvFjz
         SjZQMiT/0JCE4YisVKDi9dub4nbmbZ7/FMQJcyabffHvvIgaFHXwpFn8mrdRRenRn1NR
         iWqLlFrgVYZ59MC9OOojolxZgDkpHbvppK2mE5VWz1Fx4wSXKEph4QIVqY0OKjMaEH9f
         qOAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822521; x=1798427321;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jh4H1H0+HkwbxGkq66WoQIrtewU1WpODsa2IoTiUrOg=;
        b=PbUby6byASY9JhT5SxTJfrDLIk8XgzkggTJyop42J2VU1ydyZIq1oTUy1b0VFaT2zX
         6zN/fTm55gqW4fGJ74dnAQzjkg9bpJHccCY4qzmclRVIqtiXk44x2zbkWXLR6m1BdMCg
         2lTMWC8ObBajY3FSFtsi77d00PJ04A59Xx44rOpkuUsaO86rbNAkEWJMpoR2Tf2Yxo04
         Cmwq0KNxacpMiFmYT8VHrdbHLA1N743T3FTk9uaE40yI7YS73hPzYw7u6DW/Wd4X4yM7
         1hiLKmCDaPTdQj7XaJcSdS+yHEkszJsERafbpoRB77gmtaupaNCItVyy4uqjFCcdq6bO
         lqog==
X-Forwarded-Encrypted: i=1; AL+hErF+7/yCJKHocILSojaXeV1p4Ef3NYwUJmi2CGZX1ZKK/4ldM9BG41A/CezECpY/K3KNHEgtfLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcJTmNpNwa2xF3TmUnKGhG89nA2alnOe7CrE1yfBX22Xzb665Z
	IJg31aMEEEQu0sj1AUuxyb49fAOTMCUkunmwONAqEWVAUUrHNR8UyTcK
X-Gm-Gg: AZFdTZem5ZjgmZ1hnhyG+bPFdKRi+oWn8P2QjXZYQOTJ/T6/3lr7peltXXPT8aZumz+
	PSlJPMFiueeULGmcL+LZvwmQZFV2IEaQfYEft3HkfxsSXm2HCcdH9832YK68YP97LKGFM2yKzeE
	kre6hOQqX4NYu8BPjHL/UIyHvxXn/e0m/gDDLMNeTvK3S4OTujEWD1kAl7SrxCgzz8k92nAa9Fc
	t6NIhHP8BJ8Cwa/FLsGfIJhTRC+ZEIsdI7/Er+KzJDVaZjlmeOAdoQtbSexFFP60I/ZZmyeIKGw
	QVrgu3KCQ8PWAc/B+sd1xwF7G4XGlJk3N+pwNMktvWNyLjA5+oFlPrnSp4gHuRXvTMf0V4RqGBQ
	Qpl58Z3On9yPlnKEl4+0W/ezNbJgUPjy/Z33rgLESH7stVOsQCKBEN6wdbAH1fYpD+E8C830o4f
	UOwmrkkg8p4KgEfBemQPH7UA+Z+7jR4Da9wBR2Zq6eQ5uNI3rTU+S7WnOvhNxgYelJuwtdRk3Ma
	2wpbVl/Lkt88PXN1oUk4HmGmqNJ87yyDBI+nY3dAgmkzeVnSrWLzLnTcSbHuAqbUqIQiwlgVVUJ
	20XzcKHfLtZ0XO2F6giG2ZSIajQjf3SdwgQ51qAd83BZ0iYuIugF4xYT8ZZeT+jUz6Y7YeWSM+F
	ZilnOFLY=
X-Received: by 2002:a05:690c:300d:b0:8b4:fc2d:2fbd with SMTP id 00721157ae682-8b8e335b0cemr17344627b3.22.1797822521468;
        Sun, 20 Dec 2026 19:08:41 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8f6cbab58sm15724897b3.8.2026.12.20.19.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:40 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
	Przemyslaw Patynowski <przemyslawx.patynowski@intel.com>,
	Avinash Dayanand <avinash.dayanand@intel.com>,
	Jesse Brandeburg <jbrandeb@kernel.org>,
	Mitch Williams <mitch.a.williams@intel.com>
Subject: [PATCH iwl-net 3/5] i40e: fix SCTPv6 counter when a rejected FDIR filter is removed
Date: Mon, 21 Dec 2026 03:08:33 +0000
Message-ID: <20261221030835.2626358-4-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030835.2626358-1-jameswidner2@gmail.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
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

When the hardware reports that a sideband Flow Director filter could not
be added because the table is full, i40e_fdir_check_and_reenable()
removes the filter with i40e_delete_invalid_filter(), which also drops
the per flow type counter. For SCTP_V6_FLOW that function decrements
fd_udp6_filter_cnt instead of fd_sctp6_filter_cnt.

The SCTPv6 count is then one too high and the UDPv6 count one too low
(zero wraps to 65535) until the driver next replays its filter list, for
example after a reset or a Flow Director table flush. Both counts gate
input set changes in i40e_check_fdir_input_set(): a stale non-zero count
can make a later sctp6 or udp6 rule that needs a different input set
fail with -EOPNOTSUPP, and a UDPv6 count that fell to zero can let a new
udp6 rule change the input set an installed udp6 rule depends on.

Decrement the SCTPv6 counter.

Tested on net with a KUnit run in a QEMU guest that passes a table-full
status for an sctp6 filter to the driver's Rx handler and then runs
i40e_fdir_check_and_reenable(): without this patch the SCTPv6 count
stays at 1 and the UDPv6 count wraps to 65535, with it both are 0. Not
tested on hardware.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: efca91e89b67 ("i40e: Add flow director support for IPv6")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
The -EOPNOTSUPP return of i40e_check_fdir_input_set() was read in the
code, not run.

The test code and the logs are available on request.

 drivers/net/ethernet/intel/i40e/i40e_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index 809ba504b..fc7db969c 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -9686,7 +9686,7 @@ static void i40e_delete_invalid_filter(struct i40e_pf *pf,
 		pf->fd_udp6_filter_cnt--;
 		break;
 	case SCTP_V6_FLOW:
-		pf->fd_udp6_filter_cnt--;
+		pf->fd_sctp6_filter_cnt--;
 		break;
 	case IP_USER_FLOW:
 		switch (filter->ipl4_proto) {
-- 
2.43.0

