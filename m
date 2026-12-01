Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149485;
	b=o29l9XVonfqjG7I3NajIX1FZCTnb5d11KC62kLAb5yXbD+yVFzDYpLmnL93d9Gd5dXUi
	 L6DTnFkqN2lUIZyj6dI5sexKD9+jfSkISsFtK4E5IUvDnqZ8QnYXYIrFs/hTs+yK9I7+4
	 +7Qdoqq/4es6rwyKeChl6D5cHKCWe03IJqYsd9Lgn7HOGTW464ex7qPBseZIOdEQDiHmW
	 2TSdb3/+gMEMnk04/hPy1pltKhN0rMi6k33BtBf6z0cmlgdSsuTF4LT/nflrGlycVsWWy
	 gum9mjGb59evQtvH5Dw9GdZ8ofAPyLVDKf6jLrOMPno2PAymeGZ5ib3qdvVO/UMhhhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149485;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-JNJ;
	bh=gTL7tba18a8qpaQE20SVT3GlIeyk5Jv9o+lHpTSgvV4=;
	b=BXt9FLD8FB/Holm3vDJfAo+9RlmFiQSFdq129xzFq9afKPD7QkLDKyo0uByKVOh06OBE
	 f5hZzmCtgsiqXMwy7HeLKW8majfOvmXw5AAGyLvyVxjiGcJbu6+2FgDiqzT03uaC2KQBe
	 URBB2Ltq/C4PjnD9ga+0P6xX3pRkqHFw0Bf1XB9IPiqUExJCZtdMSaGPeH2MR5LphBhZM
	 Cg/TjCi8YRgebYBWOeAb4hQTwUBtx8BmqMJyGjjUAfqhTvdiRzF56h0/ABjEw+mSKthqe
	 C305KujEBkPOu1BaU5fpPUes5E3CWp3TsLD6P8NUqONCbAM/nrVYJhYmZlOVggi3BIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amir.fyi;
	spf=pass smtp.mailfrom=amir.fyi;
	dkim=pass header.d=amir.fyi header.i=@amir.fyi header.a=rsa-sha256 header.s=sig1 header.b=PTiMM6RK;
	arc=none smtp.remote-ip=57.103.68.24
Received: from outbound.mr.icloud.com (mr-2001k-snip4-1.eps.apple.com [57.103.68.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E08C606A329
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 18:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E08C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amir.fyi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amir.fyi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amir.fyi header.i=@amir.fyi header.a=rsa-sha256 header.s=sig1 header.b=PTiMM6RK
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-5 (Postfix) with ESMTPS id 837FB1802013;
	Tue, 01 Dec 2026 18:24:42 +0000 (UTC)
X-ICL-RepId: 01a232da-13d7-767b-b829-79ed3c0699d7
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amir.fyi; s=sig1; t=1796149484; x=1827685484; bh=gTL7tba18a8qpaQE20SVT3GlIeyk5Jv9o+lHpTSgvV4=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=PTiMM6RKDGcPBL6HulgqNolasgdXR8y708NQ9Fym+pdFlHSK+XoFQO6hXBYId3pB48Z8XZhO0zEduXlOnnaBLd5YUwAbWvfhp3SB5493ebH6o8G5h0nD7Gp4vDmQTuP0Bm4vfyaVGRHTAfTMiUyv6oCUZkSnTmXNEBu3/Hk2URg93mlCUc1n13EU+laNTu9phtmhPJTGzz827S7UekfJRX+V05PRKOvA+21HehwZlCEjFNVQtQomuFuKcJQ0Qnl64Z0cSYZQuefZTyQOXRgTD/22KjNRhDmCVktWkmEor4wINO0VI1pY15S9jTx9Ovu+GLrVKbeALWrhAYIhi2QVEw==
mail-alias-created-date: 1772325270256
Received: from archlinux.geep-firefighter.ts.net (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-5 (Postfix) with ESMTPSA id 77945180018D;
	Tue, 01 Dec 2026 18:24:40 +0000 (UTC)
From: Amir Hosseini <me@amir.fyi>
To: Mike Rapoport <rppt@kernel.org>
Cc: akpm@linux-foundation.org,
	edumazet@kernel.org,
	davem@davemloft.net,
	brauner@kernel.org,
	muchun.song@linux.dev,
	linux-mm@kvack.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH] mm/mm_init: don't shrink large system hash tables below low_limit
Date: Tue,  1 Dec 2026 18:24:38 +0000
Message-ID: <20261201182438.2672909-1-me@amir.fyi>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aw7fxwCeHX5jFYW1@kernel.org>
References: <aw7fxwCeHX5jFYW1@kernel.org>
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
X-Proofpoint-GUID: m-_D4MUXgoaps9-h-BCCVhHa4Qo1RG5a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX0tUifD553w4c
 wlYDZvzEML2kZ5DFhz7imh82H0GaZ8RoGYigIN40IeyFToDxaOqkg6m4aKkwtyjHNRW6E6ZOqKv
 lDo1nojsObWo7YhG7qy7z1O1RmFFlPw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfXxGwF9Ub1znL5
 LVieuFx2nmb4Tpj/hGqhJn2mPJgNrpYNkY/pA9T6eBx3fJZax5LxUTfOWkcfV8xVQSpvUOVmJns
 EnEIu1mgVIlHt9OVklNZoZ9/QSazGvxqB4QNwZ7rhR7tOJDBpcMCZ62mucwTZrRzFJJDMU2iRpD
 JSHND95MD8C2XIMwsYoTbaKVjzqxmPW7f6aSYEXYEEuO//Eozn4eG30LT6lWX88SlBa6cX78vF3
 8co4ShE6Ufw2Yoy4OAaXJ6amLiQAwe4mhgITnq4cK032N/L3PI5Huut/YfJ2W7sVvvV9uowNPpt
 V5yuAFPumy95BM+61YQFh4ofD29D2bSuDCp5H9RQHy8nh4pHMJpxRfHy3UNDnY=
X-Proofpoint-ORIG-GUID: m-_D4MUXgoaps9-h-BCCVhHa4Qo1RG5a
X-Authority-Info-Out: v=2.4 cv=ceNHPXDM c=1 sm=1 tr=0 ts=6b0f10eb
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=66zDSPFCUvy2ELiaIz_N:22 a=b5V6KSrH61FdRlZ3atcA:9
X-JNJ: AAAAAAABNopltUoICY2yjC8BQlLah/uOr3eyEpmvFRHZWm/wypjeib1E6A//zQHwvtK9U9
 CIzHJrwVC/jBVL5xJQ1hs6Gyb9oIdaHUduBs4NhrexY/RbI+SSPeJAJ9ZCuv7WfEnj1aNB
 vpslC+qAj4l6vMZhzqdXipe1g6JsRoZE+j+/C42KEQW1h5xAfELDTdYDQ7pz8peHHo5xyR
 B4TTe7EdAS3qmG4lu7U/sniP3zisOHqMJ9XfS9uRNEoH5BUDh7UTyDYP+pwm18IB8WmXKg
 KHsOwEN8fFV2iRZAUjifBWgBXlvpo3kSRizHbaL4Zkqz7hrltjR8WIVbiXH/lmpUooTnD1
 rWWG4QkxR3k/EMv2aCNy4ConiqDxpqiJyFWTY8kdpSacBPMAPCUQa/viyduMUqArPVbqLJ
 b++tRMNIvhYPq16CjPiOnVAH58/Ps/qz8e2JWllbMcYtssNVMhdlV6RaTMzlhcbJnJcrF6
 ramZuoV6xFKn8qlNtSPeQWAx97TFXP/JhfvyTVLoatSa48wmkJTuyBNNjxf8KyiSqSBJ5Q
 VZExVplb1Gplz3qQ1MzDAD+N8sfwbHTl1M0jBNCorIR+3TRFr4MmbG3tmW1122r+/YM9tO
 uOmtliUgmzHa56Wx52TrsGTJ2urJAeUsRiyGFfJjp26//SnDUxsbuMRw7iRZ/QGzqtVcKw
 LkGEgWQ90aGK3QsjxR2v/5RSe3H2aNBnmbsHufUN6gf68c6h8Vtstmmx64xahu2qKAEq4j
 dpeUeKjtRVL03VFX7sN5x9r1tBXrZk8ZitWwyFixMSm9DpCjvknVLEMqJDuiEy6jqFFsNs
 Mo/GxFm/1R0K6YoZgB4qq/C/TyKXo+243ZtW/oRAmwl/NYVqElxP4ntw6fapgtVZC4Pt6N
 gS488HoCqyY5m/wz95EVA3nMQfVwpt/bR9IlJRwvMSxeYCtLHY6JV9NlRGpffAY4vex7bX
 WD7/gNsVApKAWCtCJ+M5mQewBLsP856DzwetWtzQowuJJViQ84MikzY0VA1lMNz1rzTJ0T
 BM0Byu7K3XVYN089UIG0KJT7OzMfKNXpmblYgIyDnFJulTje2YTBT9t1BcviAe7Dj8aBRo
 T9han/woabjpaE8olXsFX30WlfpM3QVx8hzsOH4ZgJGc3bqyjSZQ0m/M7t1YVaSuS5PPCa
 4WzVw4g0hj9ltktUDz3sUBn/9HdGMjAs9ibsvU4jFiUjeoNy5ia+OXFeEPTF7/wSurXM2K
 VLB5G7K9lRFPn/HvUhXC/dxRnnMi4HrNrqLuAQmINGwUU5E3ZHc3dqE84dQ7K2wSAxIuSs
 5AJmhmVDFLg6p5h48OQQEDDy6EoA==

On Tue, Dec 01, 2026 at 04:55:03PM +0200, Mike Rapoport wrote:
> Since that table is allocated in an initcall why not simply replace it with
> kvmalloc_array()?

Good idea, that's much simpler. I tested it with the same fail_page_alloc
setup and the crash is gone. I'll send a patch.

> You are right that the loop should respect the low_limit, but the entire
> alloc_large_system_hash() is quite convoluted and I believe it requires
> more drastic refactoring.

TCP is where I hit this, but UDP depends on low_limit too.
udp_lib_get_port() keeps a bitmap on the stack that assumes at least 128
slots, so if the table shrinks to 64 it writes past the end. KASAN catches
it on a bind to port 0. This is very unlikely in practice. I can send a
small patch that just stops the loop at low_limit, unless you prefer to
fold it into your cleanup.

Thanks,
Amir
