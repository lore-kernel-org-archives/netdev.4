Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268142;
	b=B59JWFdDxJ+2ze1FSF6xjzGSu1Zr9mbJUv01TbHB++9b8gFp4X5wis0KFB7pyap/ajhe
	 JqBeiaE9PcY+963PfR03n05z5g9vT9VXn760/w/dtP+PTq/feENIg8+kJnyyp3/xx9ry2
	 MML4iNM6YlgTO1GX493XQhN8QzQ9XGk0wKDZCxkcd4nxo/ZMzQAF2+LQi591PlIRLrT6Y
	 eGCCfIsSklu12teWHLe6QSc3xC2hJ2vkTejNhxEObbTJ3uINbYd0S1K0AAIQd8Ni7oiYQ
	 c42w9P8pf2f1uT+ITO1gFjWGindAjpuOnF5uFnb+H/h2GUDUQOm7bKz97MYS/40UXFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wTG2tCZLepuHHAMZaolSgavGMWeH1+LbTnvwUbp5sc4=;
	b=NXsg6fGL4uOqUMAIoiuEZTzq+Vp7CeRG2V00x4A4r6eP8oOvsHEIkl/B036JRTQoGJbV
	 85KxZ2fgA+gUbWuOE/GqyecGiACf24oglLd8gNMy7CKnSmsrttMOjEuWMX9kjiaLFqIKp
	 HmYGYTQWyqTv07b/GKGVLLwZ/xcuIX/fQHqU4JZG0dEXLcTswiy2ZQxFyk43QKR6Ij7A0
	 kkcYGOfI/bdeE2U2z3gWnL9s76aMkVgX9ffa66kI0qauecIGgDhElIyITC3tmxYNEbErk
	 Wlo00J2azcEdJEzM15nfR2Q+3DWv1XAMXkv3hcbybKU9o14HNVwiYj0jIPNLIrwWb/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cellusys.com;
	spf=pass smtp.mailfrom=cellusys.com;
	dkim=pass header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=X5Z4ICIg;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1136606A331
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 17:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1136606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cellusys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cellusys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=X5Z4ICIg
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2675760f8f.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cellusys.com; s=google; t=1797268140; x=1797872940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wTG2tCZLepuHHAMZaolSgavGMWeH1+LbTnvwUbp5sc4=;
        b=X5Z4ICIgdvbfqNsBNbZ2i3/4GnxjXnudhqSCp0+tIag6ZW8ja5eK0+diYHUhOtpfY5
         FbcPhgNsxf8cEUyMONsEwyxhbooeXRKi4FuviKMFhrba9C2oKBOgH1+0uNTSsRE7oPdA
         g/z6Ziak//uncRsIJE1i3MepzZsCcZupoMvUgudi4dSgqmHoUVzY6XOD5u+vKTkNKvU7
         kF8ea9Bv12op2Uy2mOEyaLqrIKBjPzzcs8a8g8oCVBIr6LHWxufUi+XanX0jiN+4BkpU
         0Dxn58RzK5u0ghrs5GqcmEqPsHb4WE8wZmxn/DUaKfm/whPIcSKQClPWEK6xTP/SKe5y
         eCaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268140; x=1797872940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wTG2tCZLepuHHAMZaolSgavGMWeH1+LbTnvwUbp5sc4=;
        b=wY2EOZ9C9wnR3UkYNQVYGLBI1KY1co8MJW92qKzfTRlIMDWXsQYV9OIHetbbGAWium
         rJQy10TQsM9XnoD3SRluvTJtqDj5KJKjHDZxBUA/LY4LXhXicp/N1wpE1ffaNAgXpf0O
         DAjugqH6OjZA7L7gz7U29ghkOlxD06hRP9oWbI7DPKc6KNgB4+SUm8bK+MrAlhNfUw/+
         GuxmRTjmaiusOYiljJDzoN9zyTOiJJQtq3y5DzR8XZ/WlRzoPacNtjHP3TCvGXBvOIYq
         eg2dgfU+PFxzNncGS7R7V3i/mDsRxkohrIijkzcKQtIV07g6n5Y6lUckLXK6uU5kvNqH
         15VQ==
X-Forwarded-Encrypted: i=1; AL+hErEuVp9YO077KxXGdIRvQDhpyQEbjGOY8jhXP7/hH7i16Z8c+SmKaSyFNl1rVQGbeco0kB/5Qms=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eTVADMKXd81NX45hwqxOxExoBtmmNM8TowqdNEa2OQClrUt7M
	yMpk83SAig+RSIVC9JAnL2tQP/MrSUtLWt4c3x0ijNXAwxMcYvo/i6/VMNW1zHEnc8E=
X-Gm-Gg: AZFdTZfSvpPe8jZN3HjtRHaldzqSG81CER79go4tGDGdhzDL2Dllgd4U22KNHhHl0/W
	tSQFRuit601/5if8PTLZLgUQezq8SvuNand408FUh97YNMz5yqhz7uUak76AADOtgPPMuR1eAuc
	bHJaj1kztTf+GdKOc/X409Ieylc2sUDxrTlELavEHa6do7k8QHlrFUneSIG7p5cySKCk5Ee350Y
	itOFKhV82YOF83PKl8AM/uNQMfWuA3nes8doN01AS5FNxIJKrWmMHyzITrXZH5bUkksKMhjZ2fS
	QV8alJEZTif9qkgZ0MFWSSK6hSLsxJagzg8g+ZcKlZM4ODnPrgI3d3wTu/RCAROo5I+DP8pa7q5
	jKt63pW6Qkxy7nmUQvEVKf4J1uYguKNz5i0S/RUsQBLh7autsP5L+8oSwRhz0FXS6RxK4LfKfoX
	SLN5J7D4kzYVFbu28AerhYbCD4OHGjz+6WHzGmZAUhOp36omrxE5W9NGwZdRrw+gaWGQoeyLCWA
	JqGqyCI9tOXpfofQx6tlg57yCgFGhrnwEWCmP+igHsyNQLg4BV244xSK2L7obbrerpWaCKDGcd4
	HbYVlYUNzeVOdJZSCuzC6J+QR5+EnzIZIvT+Jr6mqZrfE3gMfceS2OQUF2wexmipMWi4wqqoHu9
	dHp5oUQqPYRU=
X-Received: by 2002:a05:600c:34c8:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bc34d87addmr130331285e9.26.1797268140587;
        Mon, 14 Dec 2026 09:09:00 -0800 (PST)
Received: from dscRocky-build.localdomain (ip-83-147-170-154.wfd.metro.digiweb.ie. [83.147.170.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae66fcsm179442485e9.3.2026.12.14.09.08.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:09:00 -0800 (PST)
From: Warren Briggs <wbriggs@cellusys.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev-bot+sashiko@kernel.org
Subject: Re: [PATCH net v5 2/2] sctp: drop a pending stream reconf request on peer restart
Date: Mon, 14 Dec 2026 12:08:14 -0500
Message-ID: <20261214170814.1653-1-wbriggs@cellusys.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <179719337181.3136.17691656860070138149@kernel.org>
References: <20261209191707.3301-1-wbriggs@cellusys.com> <20261209191707.3301-3-wbriggs@cellusys.com> <179719337181.3136.17691656860070138149@kernel.org>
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

I'm withdrawing this patch.

The review is right, and the commit message claimed more than the
patch does. On the sctp_sf_do_dupcook_b() path nothing purges the
outqueue, so a request that was never transmitted stays on the
control chunk list after the purge. It can still go out later with
its old request sequence number, after the user has been told it
failed and outcnt has been rolled back. The add-streams rollback also
uncounts sent_cnt_removable using the restarted peer's prsctp_capable
instead of the old one, and it can reach the stale stream->out_curr
that the failure path of sctp_process_strreset_resp() already leaves
behind. Fixing those properly needs changes in
sctp_stream_outq_migrate() and sctp_stream_alloc_out() that go beyond
what I set out to fix, so I'm not going to pursue it.

The problem the patch tried to fix is still there, for whoever wants
to look at it. If the peer restarts while one of our stream
reconfiguration requests is waiting for its answer,
sctp_assoc_update() keeps asoc->strreset_chunk and its reconf timer.
The restarted peer has no record of the request, so unless it was the
first request on the association the retransmission is answered with
"Error - Bad Sequence Number", and every later stream reset,
association reset or add-streams request on the association fails the
same way.

v6 will be patch 1 only, "sctp: carry peer capabilities across an
INIT collision", which is the issue I started with. I'll handle the
review comments on it there.

pw-bot: cr

Warren
