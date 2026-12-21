Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891960;
	b=gumM0dTK9JELGfVPHWwvb9U7VFQlIIAf/w/JUN7EKNEKqXFw2f9W0HRCzLpu3lwz/Jbn
	 RDF1/cImh9d8mxXhZKeYPIzyZYwpt8eQal0mVSA7ezAiiwjFwFsQmLDEKJXUWY4gILTxi
	 xd2MBZzy/TV3ffoEyYzhK7CS8u9aJh/ywTToymxZ83HuUxmP73gEv/1ub7c+QrELD4Z1l
	 dgc6pfPRviIzkBpu3+IN095zvMiHjVo/qJHham8WvTDvHuASqHvty2l6QcDrzmyfL04qs
	 LPfobrJ20hnzNcSxvW9UotbONpxVTBo/76jWlI3fVPlNSbi5Zsd4nIehRmAlcHT+4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y6f/Q4AkevWpAjFJVNEFbeQk1FxV5hiUqwlahFb6kfg=;
	b=1Ojxgta6bUvo+BkfrWzY598oFTKOkLupHZzkY3vJdSdiUcs2Ink7hIUVdJgi/vSaV0Z3
	 wiVmbi53cRCnI2jHajb9V1adMLuKSB7+cRQ1v/cejpxGVjJ+1LN8IJ7jrfA3nW/qs2DLK
	 fy1Uay2DePafIfUnVcmGWSuWhu0klHD5t/r1VMs9F1rzCgznzjWPg3QMh2O4c4t/EKy69
	 2206YEmLO8ehcMuj8xljXDpbUzgt9o+CNoRZAWKV6nge5OI1PYWqZCh2tZIZ/dfPc62Vp
	 ulBb5l3dCpxiPR0e+bSwL0KRjiBFwe+kuqbiM4S8QK6f1ztn85SC0f8jmuvhaGuuaIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oR+V5tB7;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB68606A686
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB68606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oR+V5tB7
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa42d64daso376290eec.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891959; x=1798496759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y6f/Q4AkevWpAjFJVNEFbeQk1FxV5hiUqwlahFb6kfg=;
        b=oR+V5tB7+XR8riiHgWUKjRIwQmt6i4XjwYmfc5qBSmcYfWGH6UKsnYRC09Yw6LnSAI
         qGVhDN85Srbu5f9zUrrzpsFm675dxKEUB7D8PT1hntuGqOPbl+sxfm3MCLuQonfX30B5
         ZAmrePi5au2ujytnUWc6TzedEYxXS1MHT2gmcYv5ib7P0UovO8uxxHms8eJ7RSmanhD0
         NPG4UGyF8ynAYDWuqV5db7gvl7Zy3c/1q25UiNJ7mRYpuDy2rzfGucA6fUPGcsEQg0H4
         OGefFmWBz0wsPo2fgEojcgmIRW3In8/JeMelub6EJRLYnV8ttakvW5EGh8Sca58Mqn5p
         fjYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891959; x=1798496759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y6f/Q4AkevWpAjFJVNEFbeQk1FxV5hiUqwlahFb6kfg=;
        b=hR6k3YHUlorUfZ8fZ3uFYwf8TJeKxBZjtGC/SwKnhjT8Kc2GRKnJzsxGdeUWdAdxCQ
         UuXj8eb01jDSfU06TQNdXPuWUi/AWvMlhrXF6GLIDdb04535phhFHgfHWwsEETL+o+Br
         0RHzkCzB4qEtHxtP5XVtRUjcF7Bd3pWyXVGSmhnc0cgYVpW23xiJ/u8FJWaSg6MpgZb9
         6pp9WGYXNgCwrLJaEtrk3Ftw/cFtNji5AMdSbkwjwzX3+l7n0URVFsIGunq8Ra1JEiYI
         ADvBZLTsY9/HDfuWkXilBYSPb4HyNOJJ1iHDWZCa+yQp9u1+Qxp8vGBHiaZzRKrv3+1y
         sjMQ==
X-Gm-Message-State: AB4q+uEWEKWvlXqabQq5dZqabMpeMTaTaVUzKBDkSyCLlb5D0GW6U3Qa
	YsGB7C/jjOnU712qgKTCnfEjcx0Dyf+7DPtxYjSJ4EUOJr3YCeWeVW25bBAPQ79v
X-Gm-Gg: AZFdTZf+M4upAFHLo96mDtolNh6k0GsjeWv8RuO0yZtPdXaCO9PXt2fzWPfaxv3V6xV
	KEeH/SFsb2f20BRZayOygbzpwDxR6s6vtLKXUTrQ+1mA/bBp0ZPHfzh4U7OYNfbt6xle8lnxMd7
	fnJD3Vg5a6pGxiQ9kqsW0ikx4WhhIFISgaAyRulUx5mVUUCf2Y0sJEvlJOF486k824aVWGdFDl/
	cvqkbK5UY6eCU0zpjoiKCokUoQsqqB9AralYBmFiFIyPjwaKPPkQtxvrMrXgoA//jTd2e3DXQjx
	hh/GBSaOe+qSdQP4cS142q/t7hB6Yt9dh6IFHFuJXqpJqrEl1fud8CdpicjOxozVHFu+B93a20U
	1lQvibM4U+14zJAGUZ8aDvUgWQmnR0kw1lbXOUGF4DJAOpWqRe6usUG1p31trXNmn+u8cjXCEBn
	NCXm8go8QXK2eaSwtuoIl+gT0LtPe3jaGvG8bVIgR7EyCuWygoChL8cQ27BDInO4dbk+mFg8JhO
	fRUpVLw7Q4Hu9SMaiz0unXV6H0s7bQpg/rRkshP0GujjjPwBWFndzaXUBxHjmZM3811FsXgiOK/
	uip0sd8jwXbWnGIg6YYP+ekuchuuPSyDmiOZZTEHpRrLF7G738tnXQYauuIoNVIbzqZa3es8RNc
	SaS+jcXJL6Y9cYJRfk4WSO2Y5HlQzGIoDcecutE4FrBCmftiCoOIhBuDfqVlQj49zKQ==
X-Received: by 2002:a05:7300:4354:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a9cfe6483mr12441326eec.5.1797891958651;
        Mon, 21 Dec 2026 14:25:58 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:54e1:5940:431c:d33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm29120516eec.13.2026.12.21.14.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:25:58 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Petr Machata <petrm@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	magomedov.murat@gmail.com
Subject: [RFC PATCH net-next 2/2] selftests: net: vxlan: test src_vni without external mode
Date: Mon, 21 Dec 2026 14:25:54 -0800
Message-ID: <20261221222554.1077961-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261221222554.1077961-1-dave.seddon.ca@gmail.com>
References: <20261221222554.1077961-1-dave.seddon.ca@gmail.com>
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

Add an FDB entry with src_vni 3000 on a VXLAN device with VNI 2000
and no "external" flag. Omit src_vni in the following commands.

Check that get finds the entry and a second add fails. Verify that
replace succeeds, changes the destination and leaves one entry for
the MAC. Check that delete removes the entry.

Without the previous patch, the first get fails.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 .../net/test_vxlan_fdb_changelink.sh          | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/tools/testing/selftests/net/test_vxlan_fdb_changelink.sh b/tools/testing/selftests/net/test_vxlan_fdb_changelink.sh
index 8b414d0edada..9bfcb73106fb 100755
--- a/tools/testing/selftests/net/test_vxlan_fdb_changelink.sh
+++ b/tools/testing/selftests/net/test_vxlan_fdb_changelink.sh
@@ -4,6 +4,7 @@
 ALL_TESTS="
 	test_set_remote
 	test_change_mc_remote
+	test_src_vni
 "
 source lib.sh
 
@@ -107,6 +108,52 @@ test_change_mc_remote()
 	log_test "MC group report after changing VXLAN remote MC->UC"
 }
 
+# Without "external" the device has one VNI. An entry added with another
+# source VNI is still found, replaced and deleted without one.
+test_src_vni()
+{
+	local mac=02:00:00:00:0b:01
+	local dump n
+	local what="FDB entry added with a source VNI"
+
+	RET=0
+
+	if ! adf_ip_link_add vx up type vxlan id 2000 dstport 4789; then
+		check_err 1 "could not create vx"
+		log_test "$what"
+		return
+	fi
+
+	bridge fdb add $mac dev vx self dst 192.0.2.20 src_vni 3000
+	check_err $? "add with a source VNI failed"
+
+	bridge fdb get $mac dev vx self &> /dev/null
+	check_err $? "get did not find the entry"
+
+	bridge fdb add $mac dev vx self dst 192.0.2.30 &> /dev/null
+	check_fail $? "a second add of the same MAC was accepted"
+
+	bridge fdb replace $mac dev vx self dst 192.0.2.40
+	check_err $? "replace failed"
+	dump=$(bridge fdb show dev vx)
+	check_err $? "FDB dump after replace failed"
+	n=$(grep -c "^$mac " <<< "$dump")
+	((n == 1))
+	check_err $? "expected 1 entry after replace, got $n"
+	grep -Fq "$mac dst 192.0.2.40 " <<< "$dump"
+	check_err $? "replace did not change the remote"
+
+	bridge fdb del $mac dev vx self &> /dev/null
+	check_err $? "del did not find the entry"
+	dump=$(bridge fdb show dev vx)
+	check_err $? "FDB dump after del failed"
+	n=$(grep -c "^$mac " <<< "$dump")
+	((n == 0))
+	check_err $? "expected no entry after del, got $n"
+
+	log_test "$what"
+}
+
 trap defer_scopes_cleanup EXIT
 
 tests_run
-- 
2.56.0

