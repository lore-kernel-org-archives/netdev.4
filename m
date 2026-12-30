Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598155;
	b=5lm5TGhIJa6THBwBvfrFuclPUn0jk54HOZkpaF7b3liPDAWOpbMqEZxhcsxfrGqFHJ7i
	 GYNZWIBS+bUNPydHAzt1eitt7w1ZopY2ATj5AeuLAKQH+QYjP+YOu7k3CADKhCjD7KSs0
	 ZEvTvxe2eccqjFuBJxrXU/wMMmxFQIUuyzaHkO3h2jf+BgV2SsSwV85rQ/9A0KjS4uUhQ
	 dNKkl7tsfFlPq5aff3F1lw7AFlL8d5JLxeMt2GPJS3ksZ1t25vOQRt7aVUAh4yyZZdAdZ
	 1FIW3Ej3WgBUOZwFDvDttfxTu6HnTdGlgMOas0A3ihrbzvUYnw6iCQ3kHUTiBITC88Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Og2LP9Pbc+WB+N71YrKp/zx/w0mJjUth5JCdKDiscZE=;
	b=FMuTRgrcdcNZhsrh0i7rU8CJPNJtg/ihUc1+1HyM8xYnZABAlWr7Mnl+inMyOozMdhPf
	 26be5ZlnpGDwyDeZDXRhiw3id+sw6C6skJ+7EP37Myk4/Q49/wxXNKAluqmC7xfz7LcHK
	 F/lKldC5sOe7ZXL6W3k+1OgBLjhvyZusCvToRkinsWFdJbSIXKipi71KEZrIQNAPql3XM
	 RfE4AOWLqxhFtI+G5rP5HjirxuED4HLitSLXncs1v7+NZPHzhJUBxy+8uUEgkxxXBDMAx
	 xe46qCgD28N4U08UJBzu/Z6km65N4OgqW0EHNhybgEtJ8KEbdKO18R4RU4qxDNvGdiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nk88VXaj;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51244606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51244606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nk88VXaj
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so11446989eec.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798598154; x=1799202954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Og2LP9Pbc+WB+N71YrKp/zx/w0mJjUth5JCdKDiscZE=;
        b=Nk88VXaj1Gh9qtWioh+zaPAdSw00bCHJ3wiuKNkzLWIm/XZi8WooTDwiQs7bIhmR8d
         sj/aGKmGExiDBjnDJojJ1EgQkg2WVpD3PzUmkVIn+AANXxvusVSYUfrwN9udHhCHYsp/
         DprZFn+lz0C5QUVO7j++eWTIdTcAJkqpoiYrb1+mPs0sBGSIvsh9wt8QSk820Iqyd0Uo
         GFfw1zK7Y21XRaIDxuJinPICENWtEjR3Ain2ZJci2p65/UT0b/NPBL8pCw9UQP49kOK9
         KUWHil5EtIwo+UCedlar3shIjgM+ncCTGRyu7yOuEA1JHJxi3mKR1IpBeRqc7LlW6l+N
         xRhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598154; x=1799202954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Og2LP9Pbc+WB+N71YrKp/zx/w0mJjUth5JCdKDiscZE=;
        b=b94xE2YHytfw3rtLJ8NmenFZrbJFQM65VgB5eytw9yBzGVmaZOKqpiSw87iaD2JlZT
         J+/4luzDwuKfHWUBF7bEZLnSi8dkW25mC2x29rAsZ4YDaAR4h1XB5yYxi+gfec4xYteY
         sfcJFrPRRYmwpdiDwo09MDphUh3FS9Xpt7Xyn3Wq04MlUQgC7PfgLpHuF+CDPFOVbmiV
         x/vijQeOzqUowzbC5TWd03bB+/gbzQnSq/Wz3jO3y2KsCfe018rxBU3TSdJddO//eroO
         +dVo57ATdbqmJZ9WPb4vBIQhGOPcN/2ah31VVo1Ba/0gAncWa34GvU6ww81i6jq6Agwi
         93vg==
X-Gm-Message-State: AB4q+uFjeyRUg4ulaH9LpTSimmxjvrKC4l11fWAI91jDc9bbnNuaZerC
	vaM/ReaGCnG9NXOQe0hBYMLIW5lt6jQjipUr6nN7RAUaIKGgbE1P5csxES9t/hLfRnKGEg==
X-Gm-Gg: AZFdTZc00nTI8KwWAktEXChTNDch13iigs2vIzh/2cnmec7y/kmqtznHvPennD+zhT1
	7we6CrBPXh+Alf5V3RnUefqNLnH0tcaqTQRTafqKZi1yRckrJr+BXPkVdQUDZX2FrHgRe9sO2SP
	3kA9sX3B4p3m0ub2KNSw5RYKFbZzeacRqUZh3zBy4EJu1rnwXalg+5QKqsf5uSS9K3XWmpkllUC
	8Kuo8pnJ25QxX+BLRM8DfPQ4AU13YLkCEiiY2TYg9btcvdJfR+WpziUIf9hcZRpX+pTNxlkqliF
	jwQnRR8WwzaBMySZPV9bU9EtduCrhLzQ58RewYmTmi1gV2jGZFNwKYOEkw7Mq8j/WXFV6ac9R+2
	3L7xQEaHk0FLl8uETF6Ege4zhcHmWlFRrzcsbtgOM9bP82gk1yWlHGxKfnV/sDjBGGp0MdvEuCz
	kBGX+V3OCm160/VmpLe6SweXOItLyCtCyGX5ZpDUj6gf4C9QYkarQKojZbclmEwA2upqKol2aMD
	yZG9wjA/FWZxTKDAtqxbsptEiwrJkQ6k7XofK4Hr5nH73qtxyRvOZneH5WVkS5EW13mIH46S+4Y
	UfJUG5TQw0M97ngPkjGhXjCZqa9CVMZ9S1xPVvOHpJYiIsgZgc26akpcGorjQ10jk8ODgby8sQH
	OSUNBicT9X5Nr96JQMqCBKJaLd/cyPvbEn5UtUqUHcNKEmkH+4clt/JyEOg8698U1qIigrli1Z/
	hm6S9nNN2m3fLAPiPq3cWEumeDNixgKGiW66yXPypZM3g=
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr38140366eec.14.1798598154324;
        Tue, 29 Dec 2026 18:35:54 -0800 (PST)
Received: from DESKTOP-4GB49L2 ([124.70.231.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm47312081eec.26.2026.12.29.18.35.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:35:53 -0800 (PST)
From: Qipeng Ding <goodmandqp@gmail.com>
To: netdev@vger.kernel.org
Cc: Hangbin Liu <hangbin.liu@linux.dev>,
	linux-kselftest@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org
Subject: [PATCH net v3] selftests: net: propagate arp/ndisc test failures
Date: Wed, 30 Dec 2026 10:35:34 +0800
Message-ID: <20261230023534.1853-1-goodmandqp@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

The ARP and NDISC tests print [FAIL] when verification fails, but
the script can still return success. The kselftest runner then
reports a pass.

Record verifier failures in EXIT_STATUS and return it after all
requested tests have run.

A later setup abort or the help selector can bypass the final exit.
Use an EXIT trap to give a recorded failure precedence on those paths
and preserve the original exit status when no verifier has failed.

Fixes: 0ea7b0a454ca ("selftests: net: arp_ndisc_untracked_subnets: test for arp_accept and accept_untracked_na")
Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
---
Changes in v3:
- Preserve verifier failures across a later setup abort or help.
- Drop the v2 Reviewed-by because v3 changes the exit handling.

Found by comparing structured protocol data with the selftest code.
ChatGPT assisted with the comparison, patch, tests and changelog.

An isolated fixture forced each of the eight checks to fail in turn.
The original script returned 0 each time and v3 returned 1. All eight
unmodified test cases passed in a QEMU guest with real namespaces.

In separate runs, an ip wrapper injected an ARP verification failure
followed by help, an NDISC setup skip or a setup command returning 2.
v2 returned 0, 4 and 2 respectively. v3 returned 1 in all three cases
and retained 0, 4 and 2 without the preceding failure.

v2: https://lore.kernel.org/netdev/20261224065001.652-1-goodmandqp@gmail.com/
- Shorten the discovery and test notes and move them below the
  separator. No code changes.
v1: https://lore.kernel.org/netdev/20261223020359.543-1-goodmandqp@gmail.com/

 tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
index eef5cbf6eeccab48acdb08842b9c763893980b7b..fcb6d2c5ce97f961b4886296b39dc567533d774d 100755
--- a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
+++ b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
@@ -151,6 +151,7 @@ arp_test_gratuitous() {
 		printf "    TEST: %-60s  [ OK ]\n" "${test_msg[*]}"
 	else
 		printf "    TEST: %-60s  [FAIL]\n" "${test_msg[*]}"
+		EXIT_STATUS=$ksft_fail
 	fi
 	cleanup
 	set +e
@@ -211,6 +212,7 @@ ndisc_test_untracked_advertisements() {
 		printf "    TEST: %-60s  [ OK ]\n" "${test_msg[*]}"
 	else
 		printf "    TEST: %-60s  [FAIL]\n" "${test_msg[*]}"
+		EXIT_STATUS=$ksft_fail
 	fi
 
 	cleanup_v6
@@ -268,6 +270,11 @@ if [ ! -x "$(command -v arping)" ]; then
 	exit $ksft_skip
 fi
 
+# Preserve a verifier failure if a later setup step or help exits early.
+trap 'if [ "$EXIT_STATUS" -eq "$ksft_fail" ]; then
+	exit "$ksft_fail"
+fi' EXIT
+
 # start clean
 cleanup &> /dev/null
 cleanup_v6 &> /dev/null
@@ -281,3 +288,5 @@ do
 	help) echo "Test names: $TESTS"; exit 0;;
 esac
 done
+
+exit "$EXIT_STATUS"
