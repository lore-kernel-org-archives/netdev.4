Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239529;
	b=jkt2IFSps5t8SCm/LwhlkH45CU58FBKlVRQUWsMCB9CKNH3D5XDic3ITv17RZ87lr0RM
	 beYDXg8NbhczgqPaQvVS04hwCXPexOphrAvB8PcVUloyuiRdRvh8ymenETo7aiFQDwZFj
	 asrf+YLzjyMhKGwXFR3z63Au6Ni85S8w86gj4dJX2+xcTy7iR906NniMDUPTWxT67tFlj
	 Vrij7EceBlbOoVgCFH2D/lqSfInJ3pg85623WRKsNy0yUKiaiKpPQL2twvcUroNQzRh2l
	 0ObUFcx3Y9FV0cfKgALvz0xreOQjH8tFODc66hKndJpfgZh0oeGo+NYi1hb5Y7Vn7cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239529;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BJC3iBPfcmTuZbJ5XgPhuhrdNUyaBwJvUXCdYtL35Es=;
	b=OgHp6Mb64j3b5kq963f9Qw8bJ9b9MwiycHrUNj2mUcfBRWeSIC8M7NOHXu55zGdMQEYF
	 hSVY1IEHoOkJJYq9QXXX08tfWOx5S+LdQGcJlL6IfCYZM56djFSQx+hlQcMXUFhVxMBnY
	 SdqstgINLsV7J5o2QPLbB9Gn/gZZxHc/OjVdD+R42IN4y+C9Z7Wjua7M4loiMHKKJfEXD
	 T4kSOiL6ExgEufqBw2QeemTiSg2kuUKny/uOC3KVDNmkMi85ebRYkrkr3rb0W3RH47xiy
	 jMJKAcmlC1K+abmRc0duG/1AqxpjwlnE4uTBd3IaNchvv0U8SQEQmR0nXjRxaXuNxsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ag2+Fajz;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D483606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D483606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ag2+Fajz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797239517; bh=BJC3iBPfcmTuZbJ5XgPhuhrdNUyaBwJvUXCdYtL35Es=;
	h=From:To:Cc:Subject:Date;
	b=Ag2+FajznYixwaO24tJ05X+1Y6Lo1is034ybDVbKR36LydSKqlr2s3dJSPYNp+d0O
	 9SEw4ux7sATLXecVI9/9jEQ47wQYuuWfJacmJf0hUMfJ/FWK5C5/g9U81M5LmyD5X1
	 miyr8liaR86O6FcQkYQZ2gy/zqtnekfsmJqLWILI=
Received: from kyz ([202.108.31.47])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2F708A01; Mon, 14 Dec 2026 17:11:55 +0800
X-QQ-mid: xmsmtpt1797239515tu19udsdx
Message-ID: <tencent_7B028D9CEC2D1C8B9C2602669A010947F808@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GZDXFrcdX9h8ICTKfPREXDlziHf6sTkZ5EwRSlX6XAQDrJJu2De
	 uearRXSnkDMhPJYHSKiQc5cfaEtjrQkKu5bYJGC4nQmhUS9D4eyfQ5D3vRmJjy54TGMkQA56i3Tl
	 +rOSERpKLUJn9oJ/i3E6cgk/o57IS0thZx3HRqwnpwE4WYxZgU6VIChSefweSv3/Qr2hes5OzR5H
	 dGPO2LfvRuXdE9TQ+6ZuY4qGC7gbBhV/Juq+OvP1W9ukFbqk72We6nbjik+PweVh4LfmGOguMkBk
	 4r7BhD/Nc4IvfF2+E+rxIFya7r3sYXnB9VzD529xiIaCdQ+PCWrITF4vP6qS9zEshCXyIPBR9nXh
	 a/miTp0AfjwCVcZ7WPsWxD9J30GZrz8+QLyLT7GHoJKSatg/YwBqVdvjrE6d56otHXJhjLhhxVLe
	 vXNagYpuPFfbhPKe5rWgrfWeYGzifZEI725nBWlkLafCUz7nNeYi0rSx1QvwNiJJjZ0bpXNn8tcN
	 MHO9QdqDBLjO3iLYPApArgM5a88XJypFGu/LbjU3Ex2uatJliKFaCrDxfFLQ/W2rrhu92cxJhn1/
	 jraLNDiNUk1908m2/6SStGY5WhfLTeJVX9wW8XURyWinn0V8Kaag/gYKW9XaHeTN1jLFXuIvkCL/
	 oHOaSbnb6Jddhu7/uUNTHva44KwvL/sfCSturpnMhykqB9O5UU2dztrP0w3gDkHrsW9QfUhyfAT0
	 KOnMcY+uXc+zl04C6zmI7WnTYyuw0SAwuLm2i9K+m05Hh+6c+TIXMgdY+KSYnmZPOA6Tk5Rh0WqI
	 Drd0iEqyDiGVINJ5DQjajg6ELHVTuEAfmP7+kw4Msi3S0u6ycTjGUVDQeMGfqecsxt6sBoK2Yfve
	 T3/Ccd6JslXXe31QrWAlLnFSscvzQmb29+tjZozR5VTQc9e0Ji+BASC9km+djKfL+r/W3s2GZogg
	 /9ejfFKLUZFcYFEzG0wKZtUe1ZW+ZCWQ7DzyN+Rkp/P1wn/ALCkRR9J3K+DzwwU+ooUlORx/DjE1
	 p5LhjPtQ==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Yunzhi Ke <1578597627@qq.com>
To: andrea.mayer@uniroma2.it
Cc: netdev@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com
Subject: [PATCH net 0/2] ipv6: sr: fix RFC 8754 receiver validation for SRH HMAC
Date: Mon, 14 Dec 2026 17:11:52 +0800
X-OQ-MSGID: <20261214091154.1018-1-1578597627@qq.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

RFC 8754 requires two receiver-side checks for HMAC-protected SRv6 packets
that Linux does not enforce: the Last Entry / Segments Left bounds
(section 4.3.1.1, S09-S11) and the current-segment destination address
check (section 2.1.2.1).  As a result, one valid HMAC-signed SRH can be
replayed with a modified destination address, Segments Left and TLV-area
bytes; the kernel then forwards the packet to an attacker-chosen address,
or decapsulates an attacker inner packet through a seg6local
decapsulation SID.

Patch 1 adds the S09-S11 checks to ipv6_srh_rcv().  Patch 2 adds the
destination address check to seg6_hmac_validate_skb().  Linux's HMAC text
does not cover the HMAC TLV D/RESERVED bits, so the D bit is not
authenticated; patch 2 therefore rejects reduced-SRH HMAC packets
(Segments Left > Last Entry) rather than trusting the D bit.  Details are
in the individual commit messages.

Tested by building v7.4-rc7 with the patches: the reproducer's attack
cases are rejected, the SRv6 selftests pass, and sparse is clean.

Yunzhi Ke (2):
  ipv6: sr: enforce RFC 8754 Last Entry and Segments Left checks
  ipv6: sr: check destination address during SRv6 HMAC verification

 net/ipv6/exthdrs.c   | 12 ++++++++++++
 net/ipv6/seg6_hmac.c | 14 ++++++++++++++
 2 files changed, 26 insertions(+)

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.43.0

